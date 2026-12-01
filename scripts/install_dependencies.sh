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

if ! node -v 2>/dev/null | grep -q "^v26"; then
curl -fsSL https://rpm.nodesource.com/setup_26.x | bash -
dnf install -y nodejs
fi

npm install -g pm2 serve