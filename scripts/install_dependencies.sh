#!/bin/bash
set -e

if ! command -v mongod >/dev/null 2>&1; then
cat > /etc/yum.repos.d/mongodb-org-8.0.repo <<'REPO'
[mongodb-org-8.0]
name=MongoDB Repository
baseurl=https://repo.mongodb.org/yum/amazon/2023/mongodb-org/8.0/$basearch/
gpgcheck=1
enabled=1
gpgkey=https://pgp.mongodb.com/server-8.0.asc
REPO
dnf install -y mongodb-org
fi
systemctl enable --now mongod

NODE_MAJOR=26
if ! node -v 2>/dev/null | grep -q “^v${NODE_MAJOR}“; then
ARCH=$(uname -m)
[ “$ARCH” = “x86_64" ] && ARCH=x64
[ “$ARCH” = “aarch64" ] && ARCH=arm64
BASE=https://nodejs.org/dist/latest-v${NODE_MAJOR}.x
FILE=$(curl -fsSL $BASE/SHASUMS256.txt | grep -o “node-v[0-9.]*-linux-${ARCH}.tar.xz” | head -1)
curl -fsSL $BASE/$FILE | tar -xJ -C /usr/local --strip-components=1
fi

npm install -g pm2 serve