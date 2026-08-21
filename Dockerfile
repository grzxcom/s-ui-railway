FROM alpine:latest

RUN apk add --no-cache curl tar

WORKDIR /app

# Download and extract s-ui v1.5.5 binary
RUN curl -L https://github.com/alireza0/s-ui/releases/download/v1.5.5/s-ui-linux-amd64.tar.gz \
    -o s-ui.tar.gz && \
    tar -xzf s-ui.tar.gz && \
    rm s-ui.tar.gz && \
    chmod +x s-ui/sui && \
    mv s-ui/sui /app/sui && \
    ls -la /app/sui

EXPOSE 2095 2096 443

CMD ["sh", "-c", "/app/sui"]

