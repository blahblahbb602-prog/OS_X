#!/usr/bin/env bash
# 4.5 Date-stamped tar backup + restore test.
SRC="${1:-./data_to_backup}"
[ -d "$SRC" ] || { echo "ERROR: source not found: $SRC" >&2; exit 1; }
STAMP=$(date +%Y%m%d_%H%M%S)
mkdir -p backups
FILE="backups/backup_$STAMP.tar.gz"
tar -czf "$FILE" -C "$(dirname "$SRC")" "$(basename "$SRC")" && echo "backup OK: $FILE" || exit 1
tar -tzf "$FILE"
mkdir -p "restore_test_$STAMP"
tar -xzf "$FILE" -C "restore_test_$STAMP" && echo "restored to restore_test_$STAMP/"
find "restore_test_$STAMP" -type f
