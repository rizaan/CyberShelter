#!/bin/bash
# rev_string.sh - reverse a string using a function
set -euo pipefail

reverse_string() {
    local input="$1"
    local reversed=""
    local i
    for (( i=${#input}-1; i>=0; i-- )); do
        reversed+="${input:i:1}"
    done
    printf '%s\n' "$reversed"
}

if [[ $# -eq 0 || -z "$1" ]]; then
    echo "Usage: $0 \"<string>\"" >&2
    exit 1
fi

reverse_string "$*"
