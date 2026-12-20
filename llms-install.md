# Installing the HookKeep MCP server

HookKeep is a hosted MCP server. There is nothing to clone, build or run locally, and no API key to copy.

## 1. Add the server

Add this entry to the MCP settings file (in Cline: MCP Servers, then Remote Servers, or `cline_mcp_settings.json`):

```json
{
  "mcpServers": {
    "hookkeep": {
      "type": "streamableHttp",
      "url": "https://mcp.hookkeep.com/mcp"
    }
  }
}
```

## 2. Sign in

The server uses OAuth 2.1 with PKCE. When the client first connects it opens a browser window at `https://app.hookkeep.com`. Sign in or create a free account (no card), then approve access. The client stores the token; nothing needs to be pasted into the settings file.

## 3. Check it works

Ask: "Create a HookKeep endpoint called test and give me its URL." Send a request to that URL, for example:

```bash
curl -X POST "<endpoint URL>" -H "Content-Type: application/json" -d '{"hello":"world"}'
```

Then ask: "Show the latest request to my test endpoint."

The full tool list is in [README.md](README.md). Documentation: https://hookkeep.com/docs. Support: hello@hookkeep.com.
