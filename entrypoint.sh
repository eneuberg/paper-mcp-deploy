#!/bin/sh
set -e
caddy start --config /etc/caddy/Caddyfile --adapter caddyfile
exec mcp-proxy --host=127.0.0.1 --port=8081 --pass-environment -- python3 -m paper_search_mcp.server
