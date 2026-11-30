#!/bin/bash
# backup.sh - Creates backup of a folder
SOURCE=${1:-$HOME/Documents}
DEST="$HOME/backup_$(date +%Y-%m-%d_%H-%M-%S).tar.gz"
echo "Backing up $SOURCE to $DEST ..."
if [ ! -d "$SOURCE" ]; then
  echo "Source folder not found, creating sample backup of Linux folder..."
  SOURCE="Linux"
fi
tar -czf "$DEST" "$SOURCE"
echo "Backup completed: $DEST"
ls -lh "$DEST"
