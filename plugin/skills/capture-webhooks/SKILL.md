---
name: capture-webhooks
description: Set up a permanent HookKeep endpoint to capture webhooks from Stripe, GitHub or any other sender, and confirm that requests arrive. Use when the user wants to receive, record or inspect webhooks, needs a webhook address to paste into a provider, or wants a request bin that keeps history.
---

# Capture webhooks with a permanent endpoint

1. Call `create_endpoint` with a short name that says what sends to it, such as `stripe-test` or `github-deploys`. It returns a permanent endpoint address that accepts any HTTP method.
2. Tell the user where to paste the endpoint address:
   - Stripe: Developers → Webhooks → Add destination, endpoint address field.
   - GitHub: the repository's Settings → Webhooks → Add webhook, payload address field, content type `application/json`.
   - Any other provider: its webhook or callback setting.
3. Call `send_test_request` to check the endpoint captures, then `list_requests` to show what arrived.
4. After the provider sends its first event, use `list_requests` and `get_request` to show it. For debugging a failed or unexpected delivery, use the debug-webhooks skill.

The endpoint address is a secret: anyone who has it can send to it. Do not post it publicly. Deleting an endpoint with `delete_endpoint` erases every request it captured, so confirm with the user before calling it.
