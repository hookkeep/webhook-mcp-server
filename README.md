# Webhook MCP server: capture, search and replay webhooks from Claude, ChatGPT and Cursor

<img src="logo.png" alt="HookKeep" width="96" align="right">

[![HookKeep MCP connector](https://glama.ai/mcp/connectors/com.hookkeep/hookkeep/badges/score.svg)](https://glama.ai/mcp/connectors/com.hookkeep/hookkeep) [![mcptry](https://mcptry.com/badge/com.hookkeep/hookkeep)](https://mcptry.com/servers/com.hookkeep/hookkeep)

[![Install in VS Code](https://img.shields.io/badge/VS_Code-Install_HookKeep-0098FF?logo=visualstudiocode&logoColor=white)](https://insiders.vscode.dev/redirect/mcp/install?name=hookkeep&config=%7B%22type%22%3A%22http%22%2C%22url%22%3A%22https%3A//mcp.hookkeep.com/mcp%22%7D) [![Install in Cursor](https://cursor.com/deeplink/mcp-install-dark.svg)](https://cursor.com/en/install-mcp?name=hookkeep&config=eyJ1cmwiOiJodHRwczovL21jcC5ob29ra2VlcC5jb20vbWNwIn0%3D) [![Add to Kiro](https://kiro.dev/images/add-to-kiro.svg)](https://kiro.dev/launch/mcp/add?name=hookkeep&config=%7B%22url%22%3A%22https%3A%2F%2Fmcp.hookkeep.com%2Fmcp%22%2C%22disabled%22%3Afalse%2C%22autoApprove%22%3A%5B%5D%7D)

**HookKeep is a hosted MCP server and private webhook inbox.** Point Stripe, GitHub or any sender at a permanent endpoint, then ask your assistant what arrived: list and search captured requests, open a request, compare two, replay one to a URL you name, or export the log. Search up to seven days of free captures or 60 days of paid captures. HookKeep stores deliveries sent to your endpoint after setup.

> This is the `hermes` branch, the version for the Hermes plugin catalog. Its skills use HookKeep only after you name it or agree to it. The skills on `main` start without that question.

**Who runs it.** HookKeep publishes this repository, its plugin and its skills, and operates the hosted service at `mcp.hookkeep.com`, `in.hookkeep.com` and `hookkeep.com` that they connect to.

Nothing to install. Endpoint addresses (`https://in.hookkeep.com/<token>`) are permanent, so you paste them into a provider once.

- **Server URL:** `https://mcp.hookkeep.com/mcp` (Streamable HTTP, OAuth 2.1 sign-in)
- **Website:** [hookkeep.com](https://hookkeep.com/?ref=github)
- **Docs:** [hookkeep.com/docs](https://hookkeep.com/docs?ref=github)
- [Try the one-hour webhook tester without an account](https://hookkeep.com/test?ref=github).
- **Pricing.** Start free without a card for 1 permanent endpoint, 1,000 captures a month and 7 days of history. The paid plan is $29 a month for 5 endpoints, 50,000 captures a month, 2 GB stored, 60 days of history and hosted replay. There is no trial. You’re charged when you subscribe and monthly until you cancel from Billing. Local replay with the CLI works with free captures too. [See pricing](https://hookkeep.com/pricing?ref=github).

> The server runs at the URL above, so this repository has no server code to build. It holds the plugin files, client configs and a small script that walks the server's OAuth discovery.

## What your assistant can do

| Tool | What it does | Try asking |
|---|---|---|
| `create_endpoint` | A permanent endpoint that accepts any HTTP method | "Create a HookKeep endpoint called stripe-test and give me its URL." |
| `list_endpoints` | Endpoints with URLs, request counts and the latest request | "Which endpoints do I have?" |
| `list_requests` | Captured requests, newest first, filtered by endpoint, time, method, signature status and text | "Show the last 5 POST requests to stripe-test." |
| `get_request` | Method, path, query, headers, body preview and replays. Increase `maxBodyBytes` for a longer preview | "Show me the newest github-deploys request in full." |
| `search_payloads` | Requests whose path, query, headers or body contain every word | "Find the invoice.payment_failed events from last week." |
| `compare_requests` | Field-by-field differences between two requests | "Compare the failed and the successful payment webhook and tell me what changed." |
| `replay_request` | Replay a stored request to a public URL you name | "Replay that request to https://staging.example.com/webhooks." |
| `send_test_request` | Send a test request to one of your own endpoints | "Send a test request to stripe-test." |
| `export_requests` | Newline-delimited JSON of captured requests | "Export everything stripe-test received." |
| `delete_endpoint` | Delete an endpoint and every request it captured | "Delete the old-test endpoint." |
| `get_account_status` | Whether the account is ready, with a link if not | "Is HookKeep ready to use?" |

Bodies and headers are encrypted at rest. Replay goes only to public addresses and is capped at 30 an hour.

**Captured requests can contain credentials.** Tool results hide headers and query values with credential-like names, such as `Authorization`, cookies and API keys. They do not hide anything in request bodies or paths. Opening, searching, comparing or exporting requests can put those secrets in your conversation, where your model provider receives them. Asking to reveal credentials (`revealSecrets`) shows the hidden values too. A replay sends the captured body to the address you name; asking to forward credentials (`forwardSecrets`) also sends the credential headers. Do either only when you trust where they go, and rotate any credential that ends up in the wrong place.

## Tool reference

Transport: Streamable HTTP at `https://mcp.hookkeep.com/mcp`. Auth: OAuth 2.1 with PKCE and dynamic client registration; each tool needs the scope shown, and the user picks scopes on the consent screen. Every tool carries MCP annotations (`readOnlyHint`, `destructiveHint`, `idempotentHint`, `openWorldHint`).

| Tool | Class | Scope | Side effects |
| --- | --- | --- | --- |
| `get_account_status` | Read | `account:read` | None. |
| `list_endpoints` | Read | `endpoints:read` | None. |
| `list_requests` | Read | `requests:read` | None. |
| `get_request` | Read | `requests:read` | None. Credential headers are redacted unless the user asks to reveal them. |
| `search_payloads` | Read | `requests:read` | None. |
| `compare_requests` | Read | `requests:read` | None. |
| `export_requests` | Read | `requests:read` | None. Returns newline-delimited JSON. |
| `create_endpoint` | Write | `endpoints:write` | Creates a new permanent endpoint (one endpoint free, five on the paid plan). |
| `send_test_request` | Write | `requests:replay` | Sends one test request to one of the account's own endpoints; it is captured like any other request. |
| `delete_endpoint` | Sensitive write | `endpoints:write` | Deletes the endpoint and every request it captured. Irreversible. |
| `replay_request` | Sensitive write | `requests:replay` | Sends a stored request to a public URL the user names; the receiving server may act on it, and it cannot be taken back. Credential headers are left out unless the user explicitly asks to forward them. Private, loopback and HookKeep's own addresses are refused. |

Errors: a tool that cannot run returns a result with `isError: true` and a plain message (unknown endpoint or request, limit reached, account not set up). An expired or revoked sign-in returns HTTP 401 with a `WWW-Authenticate` header, so the client signs in again.

The paid plan allows 30 hosted replays an hour per account, 50,000 captured requests a month, 1 MB per request body and 2 GB stored. A request over a limit is rejected with a clear status and counted, never silently dropped.

## Connect

1. Create an account at [hookkeep.com](https://hookkeep.com/?ref=github).
2. Add the server to your client with one of the guides below.
3. Sign in in the browser and approve access. Your assistant never sees a password or key.
4. Ask: "Is HookKeep ready to use?"

### Claude (claude.ai and Claude Desktop)

Open Customize → Connectors → **+ Add** → **Add custom connector**, name it HookKeep and paste `https://mcp.hookkeep.com/mcp`. If Claude asks how to register its OAuth client, choose **Register automatically**. Then choose **Connect**, sign in and allow the connection.

### ChatGPT

1. Open **Plugins** in ChatGPT on the web, choose **+**, then **Add custom MCP server**.
2. Name it HookKeep, enter `https://mcp.hookkeep.com/mcp` under Connection and choose **OAuth**.
3. Confirm the warning about custom servers, choose **Create as a plugin**, then sign in and allow the connection.
4. In a chat, type `@` and pick HookKeep.

OpenAI decides which plans may add custom MCP servers, and a workspace admin may need to allow it.

### Claude Code plugin

The plugin adds the HookKeep server plus two skills, `capture-webhooks` (set up an endpoint and paste it into Stripe or GitHub) and `debug-webhooks` (find, compare and replay a delivery that went wrong). In Claude Code:

```
/plugin install hookkeep --marketplace hookkeep/webhook-mcp-server
```

On older Claude Code versions, add the marketplace first:

```
/plugin marketplace add hookkeep/webhook-mcp-server
/plugin install hookkeep@hookkeep
```

Then run `/mcp`, choose **hookkeep** and sign in. The plugin lives in [`plugin/`](plugin/).

### Claude Code, server only

```sh
claude mcp add --transport http hookkeep https://mcp.hookkeep.com/mcp
```

Then run `/mcp` in Claude Code and choose **hookkeep** to sign in. The same command is in [`configs/claude-code.sh`](configs/claude-code.sh).

### Terminal

The [HookKeep CLI](https://github.com/hookkeep/cli) needs Node.js 18 or later and signs in through your browser:

```sh
npx hookkeep login
npx hookkeep tail
```

### Cursor

Add [`configs/cursor.json`](configs/cursor.json) to `~/.cursor/mcp.json` (or `.cursor/mcp.json` in a project):

```json
{
  "mcpServers": {
    "hookkeep": {
      "url": "https://mcp.hookkeep.com/mcp"
    }
  }
}
```

### VS Code

Add [`configs/vscode.json`](configs/vscode.json) to `.vscode/mcp.json`:

```json
{
  "servers": {
    "hookkeep": {
      "type": "http",
      "url": "https://mcp.hookkeep.com/mcp"
    }
  }
}
```

### Plugin for Kiro, Gemini CLI, Grok Build, Cursor and Hermes

This repository is also a plugin in the open [Agent Plugins](https://agent-plugins.org) format: [`plugin.json`](plugin.json), [`mcp.json`](mcp.json) and [`skills/`](skills/). It adds the HookKeep server and the `capture-webhooks` and `debug-webhooks` skills.

- **Kiro:** Powers panel → Add Custom Power → Import power from GitHub, then paste `https://github.com/hookkeep/webhook-mcp-server`.
- **Gemini CLI:** `gemini extensions install https://github.com/hookkeep/webhook-mcp-server`, then `/mcp auth hookkeep`.
- **Hermes:** `hermes plugins install hookkeep` installs the version in the Hermes plugin catalog, then `hermes mcp login hookkeep`. Hermes asks before each write-capable tool call.
- **Skills only:** `npx skills add hookkeep/webhook-mcp-server`. The skills need the HookKeep server connected as well.

### Other MCP clients

Any client that supports remote Streamable HTTP servers with OAuth works. [`examples/oauth-discovery.sh`](examples/oauth-discovery.sh) prints the protected-resource and authorization-server metadata the client reads to sign in.

## What the plugin contacts and stores

- It is configuration and Markdown only: no scripts run on install, no hooks, no telemetry.
- Every tool call goes to one address, `https://mcp.hookkeep.com/mcp`, and acts on your own HookKeep account. The tools are served by that server.
- Sign-in is OAuth in your browser. Your client stores the token; the plugin holds no key and reads no environment variables.
- The skills use HookKeep only after you name it or agree to it. A general request to receive or debug a webhook does not create an endpoint: the assistant asks first.
- Revealing or forwarding a captured request can expose the credentials in it. See [Captured requests can contain credentials](#what-your-assistant-can-do).
- `replay_request` sends a stored request to a public URL you name. `delete_endpoint` erases an endpoint and its history. Neither can be undone.
- Requests sent to your endpoints are stored by HookKeep, encrypted at rest, for the history period of your plan.

## Limits

- The paid plan includes five permanent endpoints, 50,000 captured requests a month, 1 MB per request body and 2 GB stored.
- A request over a limit is refused with a clear status and counted on your dashboard, never silently dropped.
- Paid captures expire after 60 days. Upgrading leaves existing free captures on their seven-day schedule. Deleting an endpoint erases its history.
- Free accounts: 1 endpoint, 1,000 captured requests a month, 100 MB stored and 7-day history. Local CLI replay is available. Hosted replay requires paid access.
- Not included: request transformation, forwarding rules, custom domains, team seats and a local tunnel CLI.

## Support

hello@hookkeep.com · https://hookkeep.com/support

Privacy policy: https://hookkeep.com/privacy
