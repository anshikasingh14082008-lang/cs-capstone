#!/bin/bash
# Author: Anshika Singh (Roll No: 2601060260)
# Purpose: Create a timestamped .tar.gz backup of a folder.

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"
if [ ! -d "$SOURCE" ]; then
    echo "Error: folder '$SOURCE' does not exist."
    exit 1
fi

mkdir -p "$BACKUP_DIR"
STAMP=$(date +%Y-%m-%d_%H-%M-%S)
FILE="backup_${STAMP}.tar.gz"

if tar -czf "$BACKUP_DIR/$FILE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then
    SIZE=$(du -h "$BACKUP_DIR/$FILE" | cut -f1)
    echo "Success: Backup created at $BACKUP_DIR/$FILE (Size: $SIZE)"
    echo "$STAMP SUCCESS $FILE ($SIZE)" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: backup failed."
    echo "$STAMP FAILED $SOURCE" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
