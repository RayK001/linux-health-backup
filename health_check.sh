#!/usr/bin/env bash
set -euo pipefail

LOG_FILE="${1:- $HOME/logs/health_check.log}"
DISK_WARN_PCT="${DISK_WARN_PCT:-80}"
DISK_FAIL_PCT="${DISK_FAIL_PCT:-90}"
SERVICES=("ssh" "cron")

mkdir -p "$(dirname "$LOG_FILE")"

timestamp() {
    date -u + "%Y-%m-%dT%H:%M:%SZ"
}

log_line() {
    local level ="$1"
    local msg ="$2"
    printf "[%s] [%s] %s\n" "$(timestamp)" "$level" "$msg" | tee -a "$LOG_FILE"
}

