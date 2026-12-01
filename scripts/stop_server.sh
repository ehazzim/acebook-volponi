#!/bin/bash
if command -v pm2 >/dev/null 2>&1; then
pm2 delete all || true
fi