#!/bin/bash
set -e
APP_DIR=/var/www/acebook

cd $APP_DIR/api
pm2 start npm --name acebook-api -- start

cd $APP_DIR/frontend
pm2 start serve --name acebook-frontend -- -s dist -l 80

pm2 save