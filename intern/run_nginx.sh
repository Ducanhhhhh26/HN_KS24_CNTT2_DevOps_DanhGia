#!/bin/sh
# Mục 4.1.2 – chạy trang tĩnh bằng image nginx có sẵn.
docker rm -f web-static >/dev/null 2>&1 || true

docker run -d \
  --name web-static \
  --restart=on-failure:3 \
  -p 8084:80 \
  -v "$(pwd)/intern/site:/usr/share/nginx/html:ro" \
  nginx:1.27-alpine
