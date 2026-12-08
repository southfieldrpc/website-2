#!/usr/bin/env bash
# Copies the site to the folder the web server serves. Only the files and folders listed here go out,
# so .git, this script, the README and anything added later stay private unless added to the list.
# Usage: ./publish.sh   (from any folder)
set -euo pipefail

SITE_ROOT=/var/www/srpc
cd "$(dirname "$0")"

rsync -a --delete --chmod=D755,F644 index.html 404.html css js pages assets "$SITE_ROOT/"
echo "Published to $SITE_ROOT"
