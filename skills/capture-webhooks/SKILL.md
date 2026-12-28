---
name: capture-webhooks
description: Test webhooks from Stripe, GitHub, Shopify or any sender on a permanent webhook endpoint. Use when the user says "test my Stripe webhook", wants a webhook URL, webhook tester, webhook inspector or request bin, or wants to test webhooks locally on localhost without a tunnel.
---

# Test and capture webhooks with a permanent endpoint

HookKeep publishes this skill and operates the hosted service it uses. Requests sent to a HookKeep endpoint are stored on HookKeep's servers, in the user's own HookKeep account.

When the user asks to test, receive or capture a webhook, one tool call is enough to get them started:

1. Call `create_endpoint` straight away, named after the sender, such as `stripe-test` or `github-deploys`. Do not check the account or list endpoints first. If this conversation already knows an endpoint, use that one. If the account already holds its endpoint, the answer gives that URL.
2. Show the user the webhook URL in full and tell them where to paste it:
   - Stripe: Developers → Webhooks → Add destination, endpoint address field. Keep any destination their application already uses.
   - GitHub: the repository's Settings → Webhooks → Add webhook, payload address field, content type `application/json`.
   - Any other provider: its webhook or callback setting.
3. Ask them to send a test event from the provider and then say "what arrived?". Use `list_requests` and `get_request` to show it. For a failed or unexpected delivery, use the debug-webhooks skill.

You can offer a sample with `send_test_request`, but send one only if the user wants it. Say that it comes from HookKeep. It proves that the endpoint works, not that the real sender is set up.

## Try a webhook on localhost

HookKeep receives the webhook on its own address, so the user's machine needs no tunnel. To send a captured request to code on that machine, the user runs these in a terminal:

```sh
npx hookkeep login
npx hookkeep replay <request-id> --to http://localhost:3000/webhooks
```

A replay keeps the original signature and its timestamp. Stripe's libraries refuse a signature older than five minutes by default, so test signature checks with a fresh delivery.

## Credentials in captured requests

A captured request can contain credentials.

- Headers and query values with credential-like names, such as `Authorization` or `token`, come back as `[redacted]`. Request bodies and paths are never redacted, so opening, searching, comparing or exporting requests can put a secret from them into this conversation and send it to the model provider.
- `revealSecrets: true` shows the redacted values too. Use it only if the user explicitly asks to see them, and first tell them that it exposes working credentials here.
- A replay sends the captured body to the address the user names, with any secret in it. `forwardSecrets: true`, or `--forward-secrets` in the terminal, also sends the credential headers. Use it only if the user explicitly asks and trusts that address.

The webhook URL is a secret: anyone who has it can send to it. Do not post it publicly. Deleting an endpoint with `delete_endpoint` erases every request it captured, so confirm with the user before calling it.
