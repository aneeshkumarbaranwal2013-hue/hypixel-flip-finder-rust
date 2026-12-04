FROM --platform=linux/arm64 debian:bookworm-slim

RUN apt-get update && \
    apt-get install -y --no-install-recommends ca-certificates libssl3 && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app
RUN mkdir -p /app/data

COPY app-binary /app/app-binary
RUN chmod +x /app/app-binary

ENV RETENTION_DAYS=2 \
    SERVE=1 \
    FLIP_API_HOST=0.0.0.0 \
    FLIP_API_PORT=15100 \
    WS_HOST=0.0.0.0 \
    WS_PORT=15101

EXPOSE 15100

CMD ["/app/app-binary"]
