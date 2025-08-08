FROM ghcr.io/astral-sh/uv:python3.13-alpine

WORKDIR /app

# Install dependencies
COPY pyproject.toml ./
COPY README.md ./
COPY uv.lock ./
COPY src/ ./src/

# Install pdf-reader-mcp
RUN uv sync --locked

# Expose the default port (if needed in the future)
# EXPOSE 3000

# Set the entrypoint command to run the server
ENTRYPOINT ["pdf-reader-mcp"]
