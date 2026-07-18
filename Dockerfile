FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PORT=8000 \
    DOS_GROWTH_REQUIRE_AUTH=true

WORKDIR /app

RUN pip install --no-cache-dir uv

COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-dev --no-install-project

COPY main.py README.md ./

EXPOSE 8000

CMD ["uv", "run", "--no-sync", "python", "main.py"]
