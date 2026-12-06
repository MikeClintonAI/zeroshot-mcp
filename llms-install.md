# Installing Zero Shot MCP Server (`now.zeroshot/mcp`) in Cline

This guide is designed for **Cline's 1-click MCP auto-installer** (and any MCP-compatible coding agent) to connect to the hosted **[Zero Shot](https://zeroshot.now)** Streamable HTTP MCP server at `https://api.zeroshot.now/mcp`.

- **No local install required:** Zero Node packages, zero local daemons, zero binaries.
- **No API key required to start:** Six tools (`audit_draft`, `verify_fidelity`, `list_lenses`, `search_lenses`, `suggest_lenses`, and `optimize_prompt` pre-flight audit) are **100% free and zero-auth**.
- **Optional paid/credit transforms:** `transform_text` (and full `optimize_prompt` rewrites) supports Bearer auth (50 free starter rewrites at [zeroshot.now/setup](https://zeroshot.now/setup)) or pay-per-call **x402 v2 (USDC on Base)** with a **$0 charge guarantee** if the model fails or the deterministic fidelity guard rejects the rewrite (`HTTP 422`).

---

## Step 1: Add Zero Shot to `cline_mcp_settings.json`

Add the following `zeroshot` entry under `mcpServers` in Cline's MCP settings file (`cline_mcp_settings.json`):

```json
{
  "mcpServers": {
    "zeroshot": {
      "type": "streamableHttp",
      "url": "https://api.zeroshot.now/mcp",
      "disabled": false,
      "autoApprove": [
        "audit_draft",
        "verify_fidelity",
        "list_lenses",
        "search_lenses",
        "suggest_lenses",
        "optimize_prompt"
      ]
    }
  }
}
```

> **Note for Cline:** All 6 tools listed in `autoApprove` are read-only, zero-auth, and free — they do not modify files, do not store drafts, and do not incur charges. Leave `transform_text` out of `autoApprove` unless the user explicitly enables it.

---

## Step 2 (Optional): Enable Authenticated `transform_text`

If the user wants to run `transform_text` with their Zero Shot account (includes **50 free starter rewrites**, then credits) instead of x402 per-call payment:

1. Direct the user to sign in and copy a personal API token from [https://zeroshot.now/setup](https://zeroshot.now/setup).
2. Add an `headers` block to the `zeroshot` entry in `cline_mcp_settings.json`:

```json
{
  "mcpServers": {
    "zeroshot": {
      "type": "streamableHttp",
      "url": "https://api.zeroshot.now/mcp",
      "headers": {
        "Authorization": "Bearer YOUR_ZEROSHOT_TOKEN"
      },
      "disabled": false,
      "autoApprove": [
        "audit_draft",
        "verify_fidelity",
        "list_lenses",
        "search_lenses",
        "suggest_lenses",
        "optimize_prompt"
      ]
    }
  }
}
```

If the user prefers autonomous pay-per-call settlement without an account, omit `headers` — `transform_text` returns standard **x402 v2** payment challenges (USDC on Base).

---

## Step 3: Verify the Connection

Run a quick check (or call `audit_draft` directly through Cline) to confirm the endpoint responds:

```bash
curl -fsSL https://api.zeroshot.now/v1/agent/health
```

Expected response contains `"status":"ok"` and `"endpoint":"https://api.zeroshot.now/mcp"`.

---

## Available Tools Reference

### Free Zero-Auth Tools (Ready Immediately)

| Tool | Description | Required Inputs |
| --- | --- | --- |
| `audit_draft` | Scores clarity (0–100), AI-slop tells, hedging density, and passive-aggressive/blunt tone risks; recommends the best lens. | `text` (optional: `channel`, `audience`) |
| `verify_fidelity` | Deterministic fact-preservation diff checking numbers, currencies, percentages, dates, URLs, emails, `@mentions`, and negation polarity. | `original`, `rewritten` |
| `list_lenses` | Lists the 996 tested writing lenses by category or agent availability. | *(none; optional: `category`, `agentOnly`, `limit`)* |
| `search_lenses` | Semantic search over all 996 lenses by writing goal. | `query` (optional: `limit`) |
| `suggest_lenses` | Recommends the highest-fit lenses for a draft without storing it. | `text` |
| `optimize_prompt` | Free pre-flight prompt quality audit (specificity, constraints, output format, verification criteria, ambiguity score 0–100, checklist). With Bearer auth or x402 (`dryRun != true`), also rewrites via `promptcraft`. | `prompt` (optional: `targetModel`, `dryRun`) |

### Authenticated / x402 Transform Tool

| Tool | Description | Required Inputs |
| --- | --- | --- |
| `transform_text` | Rewrites `text` with any of the 996 named lenses (e.g. `polish`, `diplomat`, `concise`, `pr-description`, `release-notes`, `promptcraft`) with automatic fidelity verification (**$0 charged** on drift/error). | `text`, `lensId` |

---

## Troubleshooting

- **Transport type:** Ensure `"type": "streamableHttp"` (not `"sse"` or `"stdio"`).
- **No local binary needed:** Do not install any npm package; `https://api.zeroshot.now/mcp` is a hosted Streamable HTTP server.
- **Standalone terminal CLI (optional):** If the user also wants the `zs` CLI on macOS or Linux, install it with:
  ```bash
  curl -fsSL https://zeroshot.now/install.sh | ZEROSHOT_CLI_ONLY=1 sh
  ```
