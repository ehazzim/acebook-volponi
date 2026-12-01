#!/bin/bash
set -euo pipefail

APP_DIR=/var/www/acebook
CONFIG_DIR=/etc/acebook

mkdir -p "$CONFIG_DIR"
if [ ! -f "$CONFIG_DIR/api.env" ]; then
  cat > "$CONFIG_DIR/api.env" <<ENV
MONGODB_URL="mongodb://127.0.0.1:27017/acebook"
NODE_ENV="production"
JWT_SECRET="$(openssl rand -hex 32)"
ENV
  chmod 600 "$CONFIG_DIR/api.env"
fi
cp "$CONFIG_DIR/api.env" "$APP_DIR/api/.env"

TOKEN=$(curl -sf -X PUT "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 60")
PUBLIC_IP=$(curl -sf -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/public-ipv4)
printf 'VITE_BACKEND_URL="http://%s:3000"\n' "$PUBLIC_IP" > "$APP_DIR/frontend/.env"

cd "$APP_DIR/api" && npm ci
cd "$APP_DIR/frontend" && npm ci && npm run build