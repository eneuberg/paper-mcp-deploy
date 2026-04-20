# paper-mcp-deploy

Deploys [paper-search-mcp](https://github.com/openags/paper-search-mcp) behind a bearer-token-authenticated HTTPS endpoint, designed for Coolify.

paper-search-mcp is a stdio MCP server. This wraps it with:

- **mcp-proxy** — stdio ↔ SSE bridge, so remote MCP clients (Claude Code, mobile, etc.) can reach it over HTTP
- **Caddy** — 10-line reverse proxy that validates `Authorization: Bearer $API_ACCESS_TOKEN` before forwarding to mcp-proxy

One container, two processes. `catatonit` reaps both.

## Deploy

1. Create a Coolify application from this repo (Dockerfile build, port 8080).
2. Set a public FQDN — Coolify/Traefik terminates TLS.
3. Add env vars (see `.env.example`). At minimum: `API_ACCESS_TOKEN` (generate with `openssl rand -hex 32`).
4. Deploy.

Container exposes `:8080` to the internal network; Caddy listens there, reverse-proxies authenticated requests to mcp-proxy on `127.0.0.1:8081`.

## Use from a client

```bash
claude mcp add paper-search https://your-host.example.com/sse \
  --scope user --transport sse \
  -H "Authorization: Bearer $API_ACCESS_TOKEN"
```

## Environment variables

See `.env.example` for the full list. Summary:

| Var | Required | Purpose |
|---|---|---|
| `API_ACCESS_TOKEN` | yes | Bearer token Caddy checks on every request |
| `PAPER_SEARCH_MCP_UNPAYWALL_EMAIL` | no | Enables Unpaywall fallback |
| `CORE_API_KEY` | no | Higher CORE rate limits |
| `SEMANTIC_SCHOLAR_API_KEY` | no | Higher S2 rate limits |
| `ZENODO_ACCESS_TOKEN` | no | Higher Zenodo rate limits |
| `DOAJ_API_KEY` | no | DOAJ only issues these to publishers |

Unauthenticated use of most sources still works — keys just raise rate limits or unlock fallback paths.

## Files

- `Dockerfile` — extends `ghcr.io/sparfenyuk/mcp-proxy`, installs paper-search-mcp from git main (PyPI 0.1.3 is missing most connectors), adds Caddy
- `Caddyfile` — `:8080` listener, bearer check, reverse proxy to `:8081`
- `entrypoint.sh` — starts Caddy in the background, execs mcp-proxy in the foreground
