#!/bin/sh
# day0-quickstart/try-now.sh — Works on any stock Mac, Linux, or Windows Git-Bash terminal with ZERO installs.
set -eu

echo "1/3 Connecting to Affine.Earth Free Zero-Float Model (https://affine.earth/v1 -> affine-earth/vqbit-m8-s4:free)..."
curl -fsS https://affine.earth/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer affine-free-commons" \
  -d '{
    "model": "affine-earth/vqbit-m8-s4:free",
    "messages": [{"role": "user", "content": "Run a cross-domain conservation check: verify STEP B-Rep Euler characteristic V - E + F = 2 on a closed hexahedron (V=8, E=12, F=6) and return the integer residual."}],
    "max_tokens": 128
  }'

printf "\n\n2/3 Querying Live MCP Domain Courts (https://affine.earth/language-invariant/mcp)...\n"
curl -fsS https://affine.earth/language-invariant/mcp \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-11-25","capabilities":{},"clientInfo":{"name":"day0-quickstart","version":"1.0.0"}}}'
printf "\n"
curl -fsS https://affine.earth/language-invariant/mcp \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/list","params":{}}' | cut -c1-400

printf "\n\n3/3 Checking Zero-Driver WebDAV Guest Commons (https://dav.affine.earth/)...\n"
PROP_HTTP="$(curl -sS -o /dev/null -w "%{http_code}" -X PROPFIND -H "Depth: 1" -H "X-Affine-User: public-guest" https://dav.affine.earth/)"
VAULT_HTTP="$(curl -sS -o /dev/null -w "%{http_code}" -H "X-Affine-User: public-guest" https://dav.affine.earth/99-Sovereign-Vault/)"
echo "WebDAV Guest Commons: PROPFIND=${PROP_HTTP} (expected 207) | /99-Sovereign-Vault/=${VAULT_HTTP} (expected 404)"
echo "Mount natively with ZERO drivers: macOS Finder Cmd+K -> https://dav.affine.earth/ (Connect as Guest)."
echo "When ready to graduate to private /99-Sovereign-Vault, WinFsp/FSKit fixed drives, or Seed Linux VMs, see day0-quickstart/UPGRADE-STAGE2.md."
