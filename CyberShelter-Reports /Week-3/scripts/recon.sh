#!/bin/bash
# recon.sh - basic recon automation: whois, nmap and dig for one target
# Usage: ./recon.sh <ip-or-domain>
set -euo pipefail

# cron runs with a minimal PATH, so set it explicitly
export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BASE_DIR="$SCRIPT_DIR/recon_output"
LOG_FILE="$SCRIPT_DIR/recon.log"

log() {
    printf '%s | %s\n' "$(date '+%F %T')" "$*" >> "$LOG_FILE"
}

usage() {
    echo "Usage: $0 <ip-or-domain>" >&2
    exit 1
}

check_tools() {
    local tool
    for tool in whois nmap dig; do
        if ! command -v "$tool" > /dev/null 2>&1; then
            echo "Error: required tool '$tool' is not installed" >&2
            log "target=${TARGET:-none} | status=FAIL | missing tool: $tool"
            exit 2
        fi
    done
}

run_whois() {
    echo "[*] whois $TARGET"
    whois "$TARGET" > "$OUT_DIR/whois.txt" 2>&1 || echo "whois returned non-zero" >> "$OUT_DIR/whois.txt"
}

run_nmap() {
    echo "[*] nmap -F $TARGET"
    nmap -F -T4 "$TARGET" -oN "$OUT_DIR/nmap.txt" > /dev/null
}

run_dig() {
    echo "[*] dig $TARGET"
    {
        echo "=== A ===";  dig +short "$TARGET" A
        echo "=== AAAA ==="; dig +short "$TARGET" AAAA
        echo "=== MX ==="; dig +short "$TARGET" MX
        echo "=== NS ==="; dig +short "$TARGET" NS
        echo "=== TXT ==="; dig +short "$TARGET" TXT
    } > "$OUT_DIR/dig.txt" 2>&1
}

main() {
    [[ $# -eq 1 && -n "$1" ]] || usage
    TARGET="$1"

    if [[ ! "$TARGET" =~ ^[A-Za-z0-9.-]+$ ]]; then
        echo "Error: '$TARGET' does not look like an IP or domain" >&2
        log "target=$TARGET | status=FAIL | invalid target"
        exit 3
    fi

    check_tools

    local stamp
    stamp="$(date '+%Y-%m-%d_%H-%M-%S')"
    OUT_DIR="$BASE_DIR/${TARGET}_${stamp}"
    mkdir -p "$OUT_DIR"

    log "target=$TARGET | status=START | out=$OUT_DIR"

    if run_whois && run_nmap && run_dig; then
        log "target=$TARGET | status=SUCCESS"
        echo "[+] Done. Results in $OUT_DIR"
    else
        log "target=$TARGET | status=FAIL"
        echo "[-] Recon failed - see $LOG_FILE" >&2
        exit 4
    fi
}

main "$@"
