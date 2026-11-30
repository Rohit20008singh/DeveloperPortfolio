#!/bin/bash
# organize_files.sh - Organizes files by extension
TARGET=${1:-.}
echo "Organizing files in $TARGET ..."
mkdir -p "$TARGET/Images" "$TARGET/Documents" "$TARGET/Scripts" "$TARGET/Others"
for file in "$TARGET"/*; do
  [ -f "$file" ] || continue
  case "$file" in
    *.jpg|*.png|*.jpeg) mv "$file" "$TARGET/Images/" ;;
    *.txt|*.md|*.pdf|*.docx) mv "$file" "$TARGET/Documents/" ;;
    *.sh|*.py) mv "$file" "$TARGET/Scripts/" ;;
    *) mv "$file" "$TARGET/Others/" ;;
  esac
done
echo "Done! Files organized."
ls -R "$TARGET" | head -20
