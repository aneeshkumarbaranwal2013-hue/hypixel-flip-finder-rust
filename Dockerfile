FROM gcr.io/distroless/cc-debian12:latest

WORKDIR /app
COPY app-binary /app/app-binary

ENV RETENTION_DAYS=2 \
    SERVE=1 \
    FLIP_API_HOST=0.0.0.0 \
    FLIP_API_PORT=15100 \
    WS_HOST=0.0.0.0 \
    WS_PORT=15101

EXPOSE 15100

CMD ["/app/app-binary"]
