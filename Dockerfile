FROM ghcr.io/sparfenyuk/mcp-proxy:v0.11.0-alpine

RUN pip install --no-cache-dir paper-search-mcp

EXPOSE 8080
ENTRYPOINT []
CMD ["mcp-proxy", "--host=0.0.0.0", "--port=8080", "--pass-environment", "--", "paper-search-mcp"]
