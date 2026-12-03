#!/bin/bash
set -e
cd ~/asklive_frontend

docker build -t asklive-frontend \
  --build-arg VITE_API_BASE=http://10.69.0.85:8080 \
  .
docker rm -f asklive_frontend 2>/dev/null || true
docker run -d --name asklive_frontend \
  --network asklive_network \
  --restart unless-stopped \
  -p 80:80 \
  asklive-frontend
docker image prune -f