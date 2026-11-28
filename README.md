# Webhook MCP server: capture, search and replay webhooks from Claude, ChatGPT and Cursor

<img src="logo.png" alt="HookKeep" width="96" align="right">

[![HookKeep MCP connector](https://glama.ai/mcp/connectors/com.hookkeep/hookkeep/badges/score.svg)](https://glama.ai/mcp/connectors/com.hookkeep/hookkeep) [![mcptry](https://mcptry.com/badge/com.hookkeep/hookkeep)](https://mcptry.com/servers/com.hookkeep/hookkeep)

[![Install in VS Code](https://img.shields.io/badge/VS_Code-Install_HookKeep-0098FF?logo=visualstudiocode&logoColor=white)](https://insiders.vscode.dev/redirect/mcp/install?name=hookkeep&config=%7B%22type%22%3A%22http%22%2C%22url%22%3A%22https%3A//mcp.hookkeep.com/mcp%22%7D) [![Install in Cursor](https://cursor.com/deeplink/mcp-install-dark.svg)](https://cursor.com/en/install-mcp?name=hookkeep&config=eyJ1cmwiOiJodHRwczovL21jcC5ob29ra2VlcC5jb20vbWNwIn0%3D)

**HookKeep is a hosted MCP server and private webhook inbox.** Point Stripe, GitHub or any sender at a permanent endpoint, then ask your assistant what arrived: list and search captured requests, open one in full, compare two, replay one to a URL you name, or export the log. History is kept for 60 days, so you can debug last week's webhook, not only the one you are watching.

Nothing to install. Endpoint addresses (`https://in.hookkeep.com/<token>`) are permanent, so you paste them into a provider once.

- **Server URL:** `https://mcp.hookkeep.com/mcp` (Streamable HTTP, OAuth 2.1 sign-in)
- **Website:** https://hookkeep.com
- **Docs:** https://hookkeep.com/docs
- **Try it without an account:** the home page gives you a temporary endpoint for one hour: https://hookkeep.com
- **Pricing:** $9 a month for five permanent endpoints. 7-day free trial, card required: your card is charged $9 when the trial ends, then every month, unless you cancel first. Cancel anytime from Billing in your account. https://hookkeep.com/pricing

> The server runs at the URL above, so this repository has no server code to build. It holds client configs and a small script that walks the server's OAuth discovery.

## What your assistant can do

| Tool | What it does | Try asking |
|---|---|---|
| `create_endpoint` | A permanent endpoint that accepts any HTTP method | "Create a HookKeep endpoint called stripe-test and give me its URL." |
| `list_endpoints` | Endpoints with URLs, request counts and the latest request | "Which endpoints do I have?" |
| `list_requests` | Captured requests, newest first, filtered by endpoint, time, method, signature status and text | "Show the last 5 POST requests to stripe-test." |
| `get_request` | One request in full: method, path, query, headers, body and replays | "Show me the newest github-deploys request in full." |
| `search_payloads` | Requests whose path, query, headers or body contain every word | "Find the invoice.payment_failed events from last week." |
| `compare_requests` | Field-by-field differences between two requests | "Compare the failed and the successful payment webhook and tell me what changed." |
| `replay_request` | Send a stored request again to a public URL you name | "Replay that request to https://staging.example.com/webhooks." |
| `send_test_request` | Send a test request to one of your own endpoints | "Send a test request to stripe-test." |
| `export_requests` | Newline-delimited JSON of captured requests | "Export everything stripe-test received." |
| `delete_endpoint` | Delete an endpoint and every request it captured | "Delete the old-test endpoint." |
| `get_account_status` | Whether the account is ready, with a link if not | "Is HookKeep ready to use?" |

Captured payloads often contain credentials, so tool results redact `Authorization`, cookie and common secret headers unless you ask to reveal them. Bodies and headers are encrypted at rest. Replay goes only to public addresses, leaves credential headers out unless you ask, and is capped at 30 an hour.

## Connect

1. Create an account at https://hookkeep.com.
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

### Claude Code

```sh
claude mcp add --transport http hookkeep https://mcp.hookkeep.com/mcp
```

Then run `/mcp` in Claude Code and choose **hookkeep** to sign in. The same command is in [`configs/claude-code.sh`](configs/claude-code.sh).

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

### Other MCP clients

Any client that supports remote Streamable HTTP servers with OAuth works. [`examples/oauth-discovery.sh`](examples/oauth-discovery.sh) prints the protected-resource and authorization-server metadata the client reads to sign in.

## Limits

- Five permanent endpoints, 50,000 captured requests a month, 1 MB per request body and 2 GB stored.
- A request over a limit is refused with a clear status and counted on your dashboard, never silently dropped.
- Requests are kept for 60 days, or until you delete the endpoint.
- Not included: request transformation, forwarding rules, custom domains, team seats and a local tunnel CLI.

## Support

hello@hookkeep.com · https://hookkeep.com/support

HookKeep is operated by Lalian Limited.
