<!-- zeroshot-brand-header:start -->
<div align="center">
  <a href="https://zeroshot.now">
    <img src="https://zeroshot.now/logo-512.png" alt="Zero Shot" width="88" height="88" />
  </a>
  <h1>Zero Shot MCP Server (<code>now.zeroshot/mcp</code>)</h1>
  <p>
    <a href="https://zeroshot.now"><img src="https://api.zeroshot.now/badge/lenses.svg" alt="Zero Shot 996 Lenses" /></a>
    <a href="https://zeroshot.now/demo"><img src="https://img.shields.io/badge/Try_Live_Demo-zeroshot.now-00e5ff?style=flat&labelColor=0b0f17" alt="Try Live Demo" /></a>
    <a href="https://api.zeroshot.now/mcp"><img src="https://img.shields.io/badge/MCP-Streamable_HTTP-ff2bd6?style=flat&labelColor=0b0f17" alt="Zero Shot MCP" /></a>
  </p>
  <p>
    <a href="https://zeroshot.now"><strong>zeroshot.now</strong></a> ·
    <a href="https://zeroshot.now/demo">Live Demo</a> ·
    <a href="https://zeroshot.now/lenses">996 Lenses</a> ·
    <a href="https://zeroshot.now/setup">Setup</a> ·
    <a href="https://zeroshot.now/agents">MCP &amp; Agents</a>
  </p>
  <p>
    <a href="https://zeroshot.now">
      <img src="https://zeroshot.now/og-zeroshot.png" alt="Zero Shot — Transform text anywhere with one hotkey (Alt+Shift+Z)" width="760" />
    </a>
  </p>
</div>
<!-- zeroshot-brand-header:end -->

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](./LICENSE)
[![Transport: Streamable HTTP](https://img.shields.io/badge/MCP-Streamable%20HTTP-22c55e.svg)](https://api.zeroshot.now/mcp)

Hosted **Streamable HTTP** [Model Context Protocol (MCP)](https://modelcontextprotocol.io) server for **[Zero Shot](https://zeroshot.now)** — 996 tested AI writing lenses with built-in draft auditing, prompt pre-flight optimization, and fact-preserving fidelity verification.

- **Endpoint:** `https://api.zeroshot.now/mcp`
- **Transport:** Streamable HTTP (`2026-07-28`, `2025-11-25`, `2025-06-18`, `2025-03-26`)
- **Zero local install required:** Connect directly over HTTPS — no Node runtime, no npm package, no local daemon.
- **No charge on drift:** `transform_text` checks that dates, numbers, URLs, and commitments survive the rewrite; if the model fails or the fidelity guard rejects a rewrite (`HTTP 422`), you are charged **$0**.

---

## Quick Install

### Claude Code (1 command)

```bash
claude mcp add --transport http zeroshot https://api.zeroshot.now/mcp
```

> Want native `/zeroshot:pr`, `/zeroshot:diplomat`, `/zeroshot:release-notes`, `/zeroshot:promptcraft`, and `/zeroshot:deslop` slash commands too? Install the [Zero Shot Claude Code & Cursor Plugin](https://github.com/MikeClintonAI/zeroshot-plugin):
> ```
> /plugin marketplace add MikeClintonAI/zeroshot-plugin
> ```

### Cursor (1-Click Deeplink or `.cursor/mcp.json`)

**[Install Zero Shot in Cursor](cursor://anysphere.cursor-deeplink/mcp/install?name=zeroshot&config=eyJ1cmwiOiJodHRwczovL2FwaS56ZXJvc2hvdC5ub3cvbWNwIn0%3D)**

Or add to `.cursor/mcp.json`:

```json
{
  "mcpServers": {
    "zeroshot": {
      "url": "https://api.zeroshot.now/mcp"
    }
  }
}
```

### VS Code (GitHub Copilot / MCP)

Add to `.vscode/mcp.json`:

```json
{
  "servers": {
    "zeroshot": {
      "type": "http",
      "url": "https://api.zeroshot.now/mcp"
    }
  }
}
```

### Windsurf

Add to `~/.codeium/windsurf/mcp_config.json`:

```json
{
  "mcpServers": {
    "zeroshot": {
      "serverUrl": "https://api.zeroshot.now/mcp"
    }
  }
}
```

### T3 Code

In **T3 Code**, open **Settings → MCP → Add Remote Streamable HTTP** and enter:

```text
https://api.zeroshot.now/mcp
```

No local runtime or auth token is needed to use all 6 free tools immediately.

### Cline (1-Click Auto-Install via `llms-install.md`)

Cline supports 1-click automated installation using [`llms-install.md`](./llms-install.md) — point Cline at this repository or paste:

```text
Install the Zero Shot MCP server following https://raw.githubusercontent.com/MikeClintonAI/zeroshot-mcp/main/llms-install.md
```

Or add manually to `cline_mcp_settings.json`:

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

### Goose (Official MCP Registry `now.zeroshot/mcp`)

Zero Shot is published in the Official MCP Registry as **`now.zeroshot/mcp`**:

```bash
# Interactive setup: choose "Add Extension" -> "Remote Extension (Streamable HTTP)"
# Name: zeroshot | URI: https://api.zeroshot.now/mcp
goose configure
```

Or add directly under `extensions:` in `~/.config/goose/config.yaml`:

```yaml
extensions:
  zeroshot:
    enabled: true
    type: streamable_http
    name: Zero Shot
    uri: https://api.zeroshot.now/mcp
```

> Want pre-built Anti-AI-Slop recipes for Goose? See [`MikeClintonAI/zeroshot-openclaw-skill`](https://github.com/MikeClintonAI/zeroshot-openclaw-skill).

### Herdr (Native Split-Pane Plugin)

Install the native **[Herdr](https://github.com/herdrdev/herdr)** plugin ([`MikeClintonAI/herdr-zeroshot`](https://github.com/MikeClintonAI/herdr-zeroshot)) for a live draft-auditing split pane, prompt pre-flight optimization, and 1-key clipboard polishing:

```bash
herdr plugin install MikeClintonAI/herdr-zeroshot
```

### Omarchy (Arch Linux + Hyprland + Wayland)

Install the native **[Omarchy](https://omarchy.org)** integration ([`MikeClintonAI/omarchy-zeroshot`](https://github.com/MikeClintonAI/omarchy-zeroshot)) for non-focus-stealing Hyprland HUD/Spotlight window rules, `.desktop` launcher, and Wayland `wl-paste`/`wl-copy` instant clipboard pipes (`Alt+Shift+Z`, `Alt+T`, `Alt+U`):

```bash
git clone https://github.com/MikeClintonAI/omarchy-zeroshot.git && ./omarchy-zeroshot/bin/omarchy-install-zeroshot
```

### Zed

Add to your Zed `settings.json`:

```json
{
  "context_servers": {
    "zeroshot": {
      "url": "https://api.zeroshot.now/mcp"
    }
  }
}
```

### Optional Zero-Dependency CLI (`zs`)

If you also want the standalone `zs` terminal CLI on macOS or Linux (no npm required):

```bash
curl -fsSL https://zeroshot.now/install.sh | ZEROSHOT_CLI_ONLY=1 sh
```

---

## Available MCP Tools

### Free Tools (No Account or Credit Card Required)

| Tool | Purpose | Key Inputs |
| --- | --- | --- |
| `audit_draft` | Score a draft for clarity, AI slop, tone friction, and rewrite worthiness before rewriting. | `text` |
| `verify_fidelity` | Compare original text against a rewrite to confirm all facts, dates, numbers, URLs, and commitments survived intact. | `original`, `rewritten` |
| `list_lenses` | Browse the 996 tested writing lenses by category or agent availability. | `category?`, `agentOnly?`, `limit?` |
| `search_lenses` | Semantic vector search across all 996 lenses by writing goal. | `query`, `limit?` |
| `suggest_lenses` | AI-ranked lens recommendations tailored to a specific draft (draft is not stored). | `text` |
| `optimize_prompt` | Pre-flight prompt engineering check that tightens ambiguous prompts before sending them to a model. | `prompt` / `text` |

### Fidelity-Verified Transforms (50 Free Starter Rewrites, Credits, or x402 USDC)

| Tool | Purpose | Pricing & Fidelity Guarantee |
| --- | --- | --- |
| `transform_text` | Rewrite `text` through any named `lensId` (e.g. `pr-description`, `diplomat`, `release-notes`, `promptcraft`, `plainenglish`, `actionitems`). | Includes **50 free starter rewrites** when signed in at [zeroshot.now](https://zeroshot.now), Zero Shot credits, or pay-per-call **x402 v2 (USDC on Base)**. **$0 charged** if the model fails or the fidelity guard rejects the rewrite (`422`). |

---

## Direct HTTP / `curl` Verification

Check server health:

```bash
curl -fsSL https://api.zeroshot.now/v1/agent/health
```

List MCP tools over Streamable HTTP:

```bash
curl -fsSL -X POST https://api.zeroshot.now/mcp \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list","params":{}}'
```

Search lenses via the REST API (free, no auth):

```bash
curl -fsSL -X POST https://api.zeroshot.now/search-lenses \
  -H "Content-Type: application/json" \
  -d '{"query":"diplomatic code review feedback","limit":5}'
```

Get smart lens picks for a draft (free, no auth):

```bash
curl -fsSL -X POST https://api.zeroshot.now/suggest-lenses \
  -H "Content-Type: application/json" \
  -d '{"text":"hey can u send me the deck by friday thx","appContext":"slack","count":5}'
```

---

## Discovery & Ecosystem Links

- **Website:** [https://zeroshot.now](https://zeroshot.now)
- **Official MCP Registry Manifest:** [`server.json`](./server.json) (`now.zeroshot/mcp`)
- **MCP Server Card:** [https://zeroshot.now/.well-known/mcp/server-card.json](https://zeroshot.now/.well-known/mcp/server-card.json)
- **OpenAPI 3.1 Spec:** [https://zeroshot.now/openapi.json](https://zeroshot.now/openapi.json)
- **Agent Skills Discovery Index:** [https://zeroshot.now/.well-known/agent-skills/index.json](https://zeroshot.now/.well-known/agent-skills/index.json)
- **LLM Summary (`llms.txt`):** [https://zeroshot.now/llms.txt](https://zeroshot.now/llms.txt)
- **Cline Auto-Install Guide:** [`llms-install.md`](./llms-install.md)
- **Claude Code & Cursor Plugin:** [MikeClintonAI/zeroshot-plugin](https://github.com/MikeClintonAI/zeroshot-plugin)
- **Herdr Native Plugin:** [MikeClintonAI/herdr-zeroshot](https://github.com/MikeClintonAI/herdr-zeroshot)
- **Omarchy / Hyprland Integration:** [MikeClintonAI/omarchy-zeroshot](https://github.com/MikeClintonAI/omarchy-zeroshot)
- **12 Spec-Compliant Agent Skills (`SKILL.md`):** [MikeClintonAI/zeroshot-skills](https://github.com/MikeClintonAI/zeroshot-skills)

## License

MIT — see [LICENSE](./LICENSE).
