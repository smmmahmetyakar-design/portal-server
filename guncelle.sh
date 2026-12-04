#!/bin/bash
# Portal guncelleme: GitHub'dan ceker, container'i gerekirse kurar.
set -e
cd "$(dirname "$0")"
DIR="$(pwd)"
git pull --ff-only

MOUNT=$(docker inspect -f '{{range .Mounts}}{{.Source}}{{end}}' portal 2>/dev/null || true)
if [ "$MOUNT" != "$DIR/site" ]; then
  echo "Portal container'i $DIR/site klasorune gore kuruluyor..."
  docker rm -f portal >/dev/null 2>&1 || true
  docker run -d --name portal --restart unless-stopped -p 80:80 \
    -v "$DIR/site":/usr/share/nginx/html:ro --memory=64m nginx:alpine >/dev/null
fi

sleep 1
curl -fs -o /dev/null http://localhost/ && echo "Portal hazir: http://umhserver" || echo "UYARI: portal cevap vermiyor (docker logs portal)"
