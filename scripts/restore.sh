#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")/.."

if [ $# -ne 1 ]; then
    echo "Usage: $0 backups/filename.sql"
    exit 1
fi

BACKUP_FILE="$1"

if [ ! -s "$BACKUP_FILE" ]; then
    echo "ERROR: Backup file not found or empty"
    exit 1
fi

echo "WARNING: Existing database data will be replaced."
read -r -p "Type YES to restore: " CONFIRM

if [ "$CONFIRM" != "YES" ]; then
    echo "Restore cancelled"
    exit 0
fi

echo "=== ChemLab Database Restore ==="

docker compose stop web

trap 'docker compose start web' EXIT

docker compose exec -T db sh -c \
    'psql -v ON_ERROR_STOP=1 --single-transaction -U "$POSTGRES_USER" -d "$POSTGRES_DB"' \
    < "$BACKUP_FILE"

echo "Database restored successfully"