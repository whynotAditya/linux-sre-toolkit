#!/usr/bin/env bash
set -euo pipefail

DISK_THRESHOLD="${DISK_THRESHOLD:-85}"
INODE_THRESHOLD="${INODE_THRESHOLD:-85}"

# RAM usage % using MemAvailable (accurate reclaimable memory)
mem_pct=$(awk '
  /^MemTotal:/     { total = $2 }
  /^MemAvailable:/ { avail = $2 }
  END { printf "%.1f", (total - avail) * 100 / total }
' /proc/meminfo)

# Root disk & inode usage % using POSIX df output
disk_pct=$(df -P / | awk 'NR==2 {print $5}' | tr -d '%')
inode_pct=$(df -Pi / | awk 'NR==2 {print $5}' | tr -d '%')

if [[ "$disk_pct" -ge "$DISK_THRESHOLD" || "$inode_pct" -ge "$INODE_THRESHOLD" ]]; then
  echo "STATUS=ALERT | RAM=${mem_pct}% | DISK(/)=${disk_pct}% | INODE(/)=${inode_pct}%"
  exit 1
fi

echo "STATUS=OK | RAM=${mem_pct}% | DISK(/)=${disk_pct}% | INODE(/)=${inode_pct}%"
