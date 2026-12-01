#!/bin/bash
# greet_user.sh - greet the current user by username
set -euo pipefail

user="${USER:-$(whoami)}"

if [[ -z "$user" ]]; then
    echo "Error: could not determine the current username" >&2
    exit 1
fi

hour=$(date +%H)
if (( 10#$hour < 12 )); then
    greeting="Good morning"
elif (( 10#$hour < 17 )); then
    greeting="Good afternoon"
else
    greeting="Good evening"
fi

echo "$greeting, $user! Today is $(date '+%A, %d %B %Y')."
