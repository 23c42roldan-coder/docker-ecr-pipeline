# Stage 1: Builder (compiles dependency wheels)
FROM python:3.12 AS builder
WORKDIR /build
COPY requirements.txt .
RUN pip wheel --no-cache-dir --no-deps --wheel-dir /build/wheels -r requirements.txt

# Stage 2: Minimal Runtime
FROM python:3.12-slim
WORKDIR /app

# Create non-root user and group
RUN groupadd -r appgroup && useradd -r -g appgroup appuser

# Install pre-built wheels from Stage 1
COPY --from=builder /build/wheels /wheels
RUN pip install --no-cache-dir /wheels/* && rm -rf /wheels

COPY --chown=appuser:appgroup app.py .
USER appuser
EXPOSE 5000
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]
