FROM alpine:3.25.0@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc

RUN mkdir -p /workspaces
RUN apk add --no-cache npm git curl podman podman-compose && \
    npm install -g @devcontainers/cli

VOLUME ["/var/lib/containers"]

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
