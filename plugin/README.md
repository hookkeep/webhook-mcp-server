# Compare Stripe renewals in Claude Code

A customer paid for a renewal but lost access. Compare the webhook for that invoice with the one from the last successful renewal. Use the invoice IDs to check when your application updated access.

## Before the next renewal

Ask Claude to create a private HookKeep endpoint. In Stripe, add the endpoint as a second destination for the invoice events you want to compare. Keep your application’s existing destination in place. HookKeep saves the requests it receives from then on, even when you close Claude.

## Compare two months

With 60 days of history, try this question once both renewals are in your inbox.

> Find the paid invoices for this customer from 35 days ago and five days ago. Compare the two webhook payloads field by field. Show me the invoice IDs, amounts paid and billing periods. Leave both requests untouched.

Check the corresponding entries in your application logs. If you need to reproduce a parsing issue, ask Claude to replay a saved request to a public test destination you control. Check for duplicate effects first. Use a fresh Stripe delivery to test signature verification.

## Account limits

Start free without a card. You get one permanent endpoint, 1,000 captures a month, 100 MB of storage and seven days of history. Local replay is available through the HookKeep CLI.

The paid plan costs $29 a month for five endpoints, 50,000 captures a month, 2 GB of storage, 60 days of history for new captures and hosted replay. Billing starts when you subscribe and continues monthly until you cancel from Billing. Both plans allow up to 1 MB per request body.

## What Claude can access

HookKeep publishes this plugin and operates the hosted service it connects to. The skills use HookKeep only after you name it or agree to it, and ask before creating an endpoint otherwise.

Sign in to HookKeep in your browser and choose the permissions to grant. The capture skill helps you set up and test an endpoint. The debugging skill searches, opens and compares requests. You choose whether to replay a request and where to send it.

HookKeep encrypts headers and bodies at rest. Common credential headers are hidden from results and left out of replays by default. Request bodies and paths are not hidden and can contain credentials. Revealing a captured request can expose them in your conversation, and replaying one sends its body to the address you name. Deleting an endpoint erases its history.
