FROM python:3.14-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    UV_PYTHON_INSTALL_DIR=/opt/uv-python \
    UV_LINK_MODE=copy \
    DATA_DIR=/data

WORKDIR /app

RUN pip install --no-cache-dir uv

COPY pyproject.toml uv.lock ./

RUN uv sync --frozen --no-cache

COPY endpoint.py ./
COPY src ./src

RUN useradd --uid 10001 --no-create-home --shell /usr/sbin/nologin daily-learner \
    && mkdir -p /data \
    && chown daily-learner:daily-learner /data

USER daily-learner

EXPOSE 8000

CMD ["/app/.venv/bin/uvicorn", "endpoint:app", "--host", "0.0.0.0", "--port", "8000"]
