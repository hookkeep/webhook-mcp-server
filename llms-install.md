# Installing the HookKeep MCP server

HookKeep is a hosted MCP server. There is nothing to clone, build or run locally, and no API key to copy.

## 1. Add the server

In Cline, run this command in a terminal:

```bash
cline mcp add hookkeep https://mcp.hookkeep.com/mcp --transport streamableHttp --yes
```

Or add this entry to the MCP settings file (in the Cline extension: MCP Servers, then Remote Servers, or edit `cline_mcp_settings.json`):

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

Other clients that support remote MCP servers use the same URL: `https://mcp.hookkeep.com/mcp` (Streamable HTTP).

## 2. Sign in

The server uses OAuth 2.1 with PKCE. When the client first connects it asks you to authorize the server and opens a browser window at `https://app.hookkeep.com`. Sign in or create a free account (no card), then allow the connection. The client stores the token; nothing needs to be pasted into the settings file.

## 3. Check it works

Ask: "Create a HookKeep endpoint called test and give me its URL." Send a request to that URL, for example:

```bash
curl -X POST "<endpoint URL>" -H "Content-Type: application/json" -d '{"hello":"world"}'
```

Then ask: "Show the latest request to my test endpoint."

The full tool list is in [README.md](README.md). Documentation: https://hookkeep.com/docs. Support: hello@hookkeep.com.
