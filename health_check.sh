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

disk_used=$(df -p / | awk 'NR==2 {gsub("%", ""); print $5}')
if ((disk_used >= DISK_FAIL_PCT)); then
    log_line "FAIL" "Root disk usage is ${disk_used}% (limit: ${DISK_FAIL_PCT}%)"
elif ((disk_used >= DISK_WARN_PCT)); then
    log_line "WARN" "Root disk usage is ${disk_used}% (limit: ${DISK_WARN_PCT}%)"
else
    log_line "OK" "Root disk usage is ${disk_used}%"
fi

ram_used=$(free | awk '/^Mem:/ {printf "%.0f", ($3/$2)*100}')
if (( ram_used >= DISK_FAIL_PCT )); then
    log_line "FAIL" "RAM usage is ${ram_used}% (limit: ${DISK_FAIL_PCT}%)"
elif ((ram_used >= DISK_WARN_PCT )); then
    log_line "WARN" "RAM usage is ${ram_used}% (limit: ${DISK_WARN_PCT}%)"
else
    log_line "OK" "RAM usage is ${ram_usage}%"
fi