# HookKeep plugin for Claude Code

HookKeep is a private webhook inbox. Point Stripe, GitHub or any other sender at a permanent endpoint (`https://in.hookkeep.com/<token>`), and Claude can list, search, compare and replay what arrived, with history kept for 60 days on the paid plan and 7 days on the free one.

## What this plugin contains

- **MCP server:** the hosted HookKeep server at `https://mcp.hookkeep.com/mcp` (Streamable HTTP). You sign in with OAuth in your browser the first time; Claude never receives a password or key. The plugin runs no local code.
- **Skill `capture-webhooks`:** creates an endpoint, tells you where to paste it in Stripe or GitHub, and checks that a test request arrives.
- **Skill `debug-webhooks`:** finds a delivery that failed or looked wrong, opens it in full, searches payloads, compares a good and a bad delivery, and offers to replay one to a URL you confirm.

## What it sends and where

Only to HookKeep, through the MCP tools you approve: tool calls go to `mcp.hookkeep.com`. Replay sends a stored request to a public URL you name, and only when you ask. Credential headers are redacted in results and left out of replays unless you explicitly ask otherwise. HookKeep encrypts captured bodies and headers at rest and deletes them when the history period ends or the endpoint is deleted.

## Install

```
/plugin install hookkeep --marketplace hookkeep/webhook-mcp-server
```

Then run `/mcp`, choose **hookkeep** and sign in.

- Docs: https://hookkeep.com/docs
- Pricing: https://hookkeep.com/pricing (start free with no card: 1 endpoint, 1,000 captured requests a month, 7-day history, no replay; or $29 a month after a 7-day free trial that needs a card)
- Privacy: https://hookkeep.com/privacy
- Support: hello@hookkeep.com
