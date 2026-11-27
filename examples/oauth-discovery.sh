#!/bin/sh
set -eu
server="https://mcp.hookkeep.com"

echo "Unauthenticated request (expect 401 with a WWW-Authenticate header):"
curl -s -o /dev/null -D - -X POST "$server/mcp" \
  -H 'content-type: application/json' \
  -H 'accept: application/json, text/event-stream' \
  -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18","capabilities":{},"clientInfo":{"name":"discovery-example","version":"1.0.0"}}}' \
  | grep -i -E '^(HTTP|www-authenticate)'

echo
echo "Protected resource metadata:"
curl -s "$server/.well-known/oauth-protected-resource"
echo
echo
echo "Authorization server metadata:"
curl -s "$server/.well-known/oauth-authorization-server"
echo
