FROM alpine:latest

RUN apk add --no-cache curl tar file

WORKDIR /app

# Download and extract s-ui v1.5.5 binary
RUN curl -L https://github.com/alireza0/s-ui/releases/download/v1.5.5/s-ui-linux-amd64.tar.gz \
    -o s-ui.tar.gz && \
    tar -xzf s-ui.tar.gz && \
    rm s-ui.tar.gz && \
    chmod 755 s-ui && \
    ls -la s-ui && \
    file s-ui

EXPOSE 2095 2096 443

CMD ["/app/s-ui"]
