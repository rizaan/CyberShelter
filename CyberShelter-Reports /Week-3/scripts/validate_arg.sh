#!/bin/bash
# validate_arg.sh - require one argument and validate it is a port number
set -euo pipefail

if [[ $# -eq 0 ]]; then
    echo "Error: no argument provided" >&2
    echo "Usage: $0 <port 1-65535>" >&2
    exit 1
fi

port="$1"

if [[ ! "$port" =~ ^[0-9]+$ ]]; then
    echo "Error: '$port' is not a number" >&2
    exit 2
fi

if (( 10#$port < 1 || 10#$port > 65535 )); then
    echo "Error: $port is outside the valid range 1-65535" >&2
    exit 3
fi

echo "Valid port: $port"
