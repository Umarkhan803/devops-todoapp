#!/usr/bin/env bash
#./bash.sh "your commit message"

set -e 

if [ -z "$1" ]; then
    echo "Usage: $0 \"commit message\""
    exit 1
fi
git pull
git add -A
git commit -m "Umar khan update: $1" 
git push