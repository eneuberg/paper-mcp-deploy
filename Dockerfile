FROM ghcr.io/sparfenyuk/mcp-proxy:v0.11.0

ENV PATH="/usr/local/bin:$PATH" \
    UV_PYTHON_PREFERENCE=only-system

RUN python3 -m ensurepip && \
    pip install --no-cache-dir paper-search-mcp && \
    apk add --no-cache caddy

COPY Caddyfile /etc/caddy/Caddyfile
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

EXPOSE 8080

ENTRYPOINT ["catatonit", "--", "/usr/local/bin/entrypoint.sh"]
