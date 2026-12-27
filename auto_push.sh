#!/usr/bin/env bash
set -e

msg="${1:-auto update $(date '+%Y-%m-%d %H:%M:%S')}"

git add .
if git diff --cached --quiet; then
  echo "No changes to commit."
  exit 0
fi

git commit -m "$msg"
git push -u origin main
