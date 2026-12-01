#!/bin/bash
# file_info.sh - check whether a file exists and report its size
set -euo pipefail

if [[ $# -ne 1 ]]; then
    echo "Usage: $0 <file>" >&2
    exit 1
fi

file="$1"

if [[ ! -e "$file" ]]; then
    echo "Error: '$file' does not exist" >&2
    exit 2
fi

if [[ ! -f "$file" ]]; then
    echo "Error: '$file' is not a regular file" >&2
    exit 3
fi

size=$(stat -c %s "$file")
echo "File: $file"
echo "Size: $size bytes ($(du -h "$file" | cut -f1))"
