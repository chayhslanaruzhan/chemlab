#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")/.."

umask 077

mkdir -p backups

BACKUP_FILE="backups/chemlab_$(date +%Y%m%d_%H%M%S).sql"

echo "=== ChemLab Database Backup ==="

if docker compose exec -T db sh -c \
    'pg_dump -U "$POSTGRES_USER" -d "$POSTGRES_DB" --clean --if-exists --no-owner --no-privileges' \
    > "${BACKUP_FILE}.tmp"; then

    mv "${BACKUP_FILE}.tmp" "$BACKUP_FILE"
else
    rm -f "${BACKUP_FILE}.tmp"
    echo "Backup failed"
    exit 1
fi

echo "Backup completed successfully"
echo "File: $BACKUP_FILE"

ls -lh "$BACKUP_FILE"