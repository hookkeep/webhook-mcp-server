---
name: capture-webhooks
description: Test webhooks from Stripe, GitHub, Shopify or any sender on a permanent webhook endpoint. Use when the user says "test my Stripe webhook", wants a webhook URL, webhook tester, webhook inspector or request bin, or wants to try a webhook on localhost without a tunnel.
---

# Test and capture webhooks with a permanent endpoint

Get the user to a captured request in this conversation. Do not stop at an empty list.

1. Call `list_endpoints`. Use an endpoint that already fits the sender. If there is none, call `create_endpoint` with a short name that says what sends to it, such as `stripe-test` or `github-deploys`. It returns a permanent webhook URL that accepts any HTTP method.
2. Call `send_test_request` with a small sample body that looks like the event the user cares about, for example a Stripe `invoice.payment_failed` event. Then call `get_request` and show the user what was captured. Say that this is a sample from HookKeep. It proves that the endpoint works, not that the real sender is set up.
3. Tell the user where to paste the webhook URL:
   - Stripe: Developers → Webhooks → Add destination, endpoint address field. Keep any destination their application already uses.
   - GitHub: the repository's Settings → Webhooks → Add webhook, payload address field, content type `application/json`.
   - Any other provider: its webhook or callback setting.
4. After the provider sends its first event, use `list_requests` and `get_request` to show it. For a failed or unexpected delivery, use the debug-webhooks skill.

## Try a webhook on localhost

HookKeep receives the webhook on its own address, so the user's machine needs no tunnel. To send a captured request to code on that machine, the user runs these in a terminal:

```sh
npx hookkeep login
npx hookkeep replay <request-id> --to http://localhost:3000/webhooks
```

A replay keeps the original signature and its timestamp. Stripe's libraries refuse a signature older than five minutes by default, so test signature checks with a fresh delivery.

The webhook URL is a secret: anyone who has it can send to it. Do not post it publicly. Deleting an endpoint with `delete_endpoint` erases every request it captured, so confirm with the user before calling it.
