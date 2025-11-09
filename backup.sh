#!/usr/bin/env bash
# backup.sh - simple system backup

set -euo pipefail

BACKUP_SOURCES="/etc /home/$USER/Documents"
BACKUP_DEST="$HOME/backups"
mkdir -p "$BACKUP_DEST"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DEST/backup_$TIMESTAMP.tar.gz"

echo "Creating backup..."
tar -czpf "$BACKUP_FILE" $BACKUP_SOURCES
echo "Backup saved to $BACKUP_FILE"
