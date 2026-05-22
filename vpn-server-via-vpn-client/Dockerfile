# syntax=docker/dockerfile:1
FROM debian:trixie-slim

ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y \
    iproute2 \
    iptables \
    openvpn && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /opt/vpn-server-via-vpn-client

COPY --chmod=0755 bootstrap.sh up.sh down.sh entrypoint.sh ./

HEALTHCHECK --interval=30s --timeout=5s --start-period=60s --start-interval=5s --retries=3 \
    CMD grep -q '^[[:space:]]*tun0:' /proc/net/dev || exit 1

ENTRYPOINT ["./entrypoint.sh"]