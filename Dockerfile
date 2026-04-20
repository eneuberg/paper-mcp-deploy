FROM ghcr.io/sparfenyuk/mcp-proxy:v0.11.0

ENV PATH="/usr/local/bin:$PATH" \
    UV_PYTHON_PREFERENCE=only-system

RUN python3 -m ensurepip && \
    pip install --no-cache-dir paper-search-mcp

EXPOSE 8080

ENTRYPOINT ["catatonit", "--", "mcp-proxy"]
CMD ["--host=0.0.0.0", "--port=8080", "--pass-environment", "--", "python3", "-m", "paper_search_mcp.server"]
