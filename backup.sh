#!/usr/bin/env bash
set -euo pipefail

SRC_DIR="./data"
DEST_DIR="./backups"
TS="$(date +%F)"
ARCHIVE="backup_${TS}.zip"

mkdir -p "$DEST_DIR"

if [ -d "$SRC_DIR" ]; then
  zip -r "$ARCHIVE" "$SRC_DIR" >/dev/null
  mv "$ARCHIVE" "$DEST_DIR/"
  echo "Backup erstellt: $DEST_DIR/$ARCHIVE"
else
  echo "Fehler: Verzeichnis $SRC_DIR existiert nicht." >&2
  exit 1
fi
