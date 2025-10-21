# ===========================
# Base: LiveKit server image
# ===========================
FROM livekit/livekit-server:latest AS livekit

# ===========================
# Stage 2: Caddy proxy layer
# ===========================
FROM caddy:2.8.4-alpine

# Copy LiveKit binary ke layer Caddy
COPY --from=livekit /bin/livekit-server /usr/local/bin/livekit-server

# Tambahkan config files
COPY livekit.yaml /etc/livekit.yaml
COPY Caddyfile /etc/caddy/Caddyfile

# Env default
ENV LIVEKIT_CONFIG=/etc/livekit.yaml
ENV LIVEKIT_KEYS=devkey:secret
ENV LIVEKIT_NODE_IP=0.0.0.0

# Buka port HTTPS
EXPOSE 443
EXPOSE 80

# Jalankan LiveKit dan Caddy bersamaan
CMD ["sh", "-c", "livekit-server --dev --bind=0.0.0.0 --node-ip=$LIVEKIT_NODE_IP --config /etc/livekit.yaml & caddy run --config /etc/caddy/Caddyfile --adapter caddyfile"]
