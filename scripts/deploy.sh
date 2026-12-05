#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")/.."

echo "=== ChemLab Deployment ==="

if [ ! -f .env ]; then
    echo "ERROR: .env file not found"
    exit 1
fi

docker compose config --quiet

docker compose up -d --build --wait

docker compose ps

curl -fsS http://127.0.0.1:8080/health

echo
echo "Deployment completed successfully"
echo "Website: http://127.0.0.1:8080"