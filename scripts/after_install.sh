#!/bin/bash
set -e

APP_DIR=“/var/www/acebook”
WEB_ROOT=“/usr/share/nginx/html”

echo “Installing API dependencies...”
cd “$APP_DIR/api”
npm ci --omit=dev

echo “Building frontend...”
cd “$APP_DIR/frontend”
npm ci
npm run build

rm -rf “${WEB_ROOT:?}“/*
if [ -d “$APP_DIR/frontend/dist” ]; then
cp -r “$APP_DIR/frontend/dist/“* “$WEB_ROOT/”
elif [ -d “$APP_DIR/frontend/build” ]; then
cp -r “$APP_DIR/frontend/build/“* “$WEB_ROOT/”
fi
# Link persistent production environment variables so OVERWRITE doesn’t wipe them
if [ -f /etc/acebook/.env ]; then
ln -sf /etc/acebook/.env “$APP_DIR/api/.env”
fi

chown -R ec2-user:ec2-user “$APP_DIR”

echo “AfterInstall tasks complete.”