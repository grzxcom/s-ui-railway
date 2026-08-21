FROM alpine:latest

# Install required dependencies
RUN apk add --no-cache curl tar gzip

WORKDIR /app

# Download and extract s-ui v1.5.5 binary
RUN curl -sSL https://github.com/alireza0/s-ui/releases/download/v1.5.5/s-ui-linux-amd64.tar.gz \
    -o s-ui.tar.gz && \
    tar -xzf s-ui.tar.gz && \
    rm s-ui.tar.gz && \
    ls -la && \
    chmod +x s-ui && \
    chmod +x /app/s-ui && \
    ls -la /app/s-ui

# Create a non-root user for security
RUN addgroup -g 1000 appuser && \
    adduser -D -u 1000 -G appuser appuser && \
    chown -R appuser:appuser /app

USER appuser

EXPOSE 2095 2096 443

HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD curl -f http://localhost:2095/ || exit 1

ENTRYPOINT ["/app/s-ui"]

