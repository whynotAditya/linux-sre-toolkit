#!/usr/bin/env bash
set -euo pipefail

LOG_FILE="${1:-}"

if [[ -z "$LOG_FILE" || ! -f "$LOG_FILE" ]]; then
  echo "Usage: $(basename "$0") <path-to-log-file>" >&2
  exit 1
fi

total_reqs=$(wc -l < "$LOG_FILE")
err_4xx=$(grep -cE ' 4[0-9]{2}([[:space:]]|$)' "$LOG_FILE" || true)
err_5xx=$(grep -cE ' 5[0-9]{2}([[:space:]]|$)' "$LOG_FILE" || true)

echo "=== Log Summary: $LOG_FILE ==="
echo "Total Requests : $total_reqs"
echo "4xx Client Err : $err_4xx"
echo "5xx Server Err : $err_5xx"
echo ""
echo "Top 5 IPs:"
awk '{print $1}' "$LOG_FILE" | sort | uniq -c | sort -rn | head -n 5
