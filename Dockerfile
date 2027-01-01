FROM ghcr.io/astral-sh/uv:0.13.11-python3.13-trixie-slim@sha256:0d5be3897ce6466cace2b84cc82f594118b06b781a31d562473d5be92b805715

WORKDIR /app

ENV UV_COMPILE_BYTECODE=1 \
    UV_LINK_MODE=copy

COPY pyproject.toml README.md LICENSE uv.lock ./

RUN --mount=type=cache,target=/root/.cache/uv \
    uv sync --locked --no-install-project --no-dev

COPY src /app/src

RUN --mount=type=cache,target=/root/.cache/uv \
    uv sync --locked --no-dev

ENV PATH="/app/.venv/bin:$PATH"

ENTRYPOINT ["mqtt-mcp"]
