#!/usr/bin/env bash
set -euo pipefail

# RAM usage % using MemAvailable (accurate reclaimable memory)
mem_pct=$(awk '
  /^MemTotal:/     { total = $2 }
  /^MemAvailable:/ { avail = $2 }
  END { printf "%.1f", (total - avail) * 100 / total }
' /proc/meminfo)

# Root disk & inode usage % using POSIX df output
disk_pct=$(df -P / | awk 'NR==2 {print $5}' | tr -d '%')
inode_pct=$(df -Pi / | awk 'NR==2 {print $5}' | tr -d '%')

echo "RAM=${mem_pct}% | DISK(/)=${disk_pct}% | INODE(/)=${inode_pct}%"
