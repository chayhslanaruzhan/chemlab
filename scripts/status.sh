#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")/.."

echo "=== ChemLab Container Status ==="
docker compose ps

echo
echo "=== Health Check ==="
curl -fsS http://127.0.0.1:8080/health

echo
echo "=== Resource Usage ==="
docker stats --no-stream chemlab-web chemlab-db

echo
echo "=== Recent Logs ==="
docker compose logs --tail=20 web