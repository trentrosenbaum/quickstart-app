FROM python:3.12-slim AS base

WORKDIR /app

FROM base AS builder

COPY pyproject.toml README.md ./
COPY src/ src/

RUN pip install --no-cache-dir build && \
    python -m build --wheel && \
    pip install --no-cache-dir dist/*.whl

FROM base AS runtime

COPY --from=builder /usr/local/lib/python3.12/site-packages /usr/local/lib/python3.12/site-packages
COPY --from=builder /usr/local/bin/quickstart-app /usr/local/bin/quickstart-app

USER nobody

ENTRYPOINT ["quickstart-app"]
