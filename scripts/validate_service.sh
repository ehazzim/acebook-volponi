#!/bin/bash
set -e
sleep 10
curl -fs http://localhost:80 > /dev/null
curl -s -o /dev/null -w "%{http_code}" http://localhost:3000/posts | grep -q "401"