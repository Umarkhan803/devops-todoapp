#!/usr/bin/env bash
# Usage: ./gitpush.sh "your commit message"

set -e  # stop if any command fails

if [ -z "$1" ]; then
    echo "Usage: $0 \"commit message\""
    exit 1
fi

git add -A
git commit -m "$1"
git push