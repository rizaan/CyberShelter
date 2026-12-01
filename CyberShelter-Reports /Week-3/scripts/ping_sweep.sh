#!/bin/bash
# ping_sweep.sh - ping each IP in a list and report UP / DOWN
set -euo pipefail

if [[ $# -gt 0 ]]; then
    ips=("$@")
else
    ips=("127.0.0.1" "8.8.8.8" "1.1.1.1" "192.0.2.1")
fi

up=0
down=0
for ip in "${ips[@]}"; do
    if ping -c 1 -W 1 "$ip" > /dev/null 2>&1; then
        echo "[UP]   $ip"
        up=$((up + 1))
    else
        echo "[DOWN] $ip"
        down=$((down + 1))
    fi
done

echo "Summary: $up up, $down down, ${#ips[@]} total"
