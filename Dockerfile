FROM ghcr.io/astral-sh/uv:python3.13-alpine

WORKDIR /app

# Install dependencies
COPY pyproject.toml ./
COPY README.md ./
COPY uv.lock ./
COPY src/ ./src/

ENV UV_COMPILE_BYTECODE=1
ENV UV_SYSTEM_PYTHON=true
# Install pdf-reader-mcp
RUN uv pip install --editable .

# Expose the default port (if needed in the future)
# EXPOSE 3000

# Set the entrypoint command to run the server
ENTRYPOINT ["pdf-reader-mcp"]
