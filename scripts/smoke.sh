#!/usr/bin/env bash
set -euo pipefail

echo "1/4 Validating server.json..."
python3 - <<'PY'
import json
with open("server.json", "r", encoding="utf-8") as f:
    data = json.load(f)
assert data["name"] == "now.zeroshot/mcp", f"unexpected name: {data.get('name')}"
assert len(data["description"]) <= 100, "description exceeds 100 chars"
remotes = data.get("remotes", [])
assert remotes and remotes[0]["type"] == "streamable-http"
assert remotes[0]["url"] == "https://api.zeroshot.now/mcp"
assert "packages" not in data, "remote-only server.json must not declare npm packages"
print("  OK:", data["name"], data["version"])
PY

echo "2/4 Checking https://api.zeroshot.now/v1/agent/health..."
HEALTH="$(curl -fsSL https://api.zeroshot.now/v1/agent/health)"
python3 -c 'import json,sys; d=json.loads(sys.argv[1]); assert d.get("status")=="ok"; assert d["mcp"]["endpoint"]=="https://api.zeroshot.now/mcp"; print("  OK:", d["worker"], d["timestamp"])' "$HEALTH"

echo "3/4 Checking https://zeroshot.now/.well-known/mcp/server-card.json..."
CARD="$(curl -fsSL https://zeroshot.now/.well-known/mcp/server-card.json)"
python3 -c 'import json,sys; d=json.loads(sys.argv[1]); assert d.get("name")=="now.zeroshot/mcp"; assert any(r.get("url")=="https://api.zeroshot.now/mcp" for r in d.get("remotes",[])); print("  OK:", d["name"], d["version"])' "$CARD"

echo "4/4 Checking MCP tools/list on https://api.zeroshot.now/mcp..."
RESP="$(curl -fsSL -X POST https://api.zeroshot.now/mcp \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list","params":{}}')"
echo "$RESP" | grep -q '"transform_text"'
echo "$RESP" | grep -q '"search_lenses"'
echo "  OK: MCP tools/list verified."
