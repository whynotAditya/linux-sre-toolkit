# linux-sre-toolkit

Lightweight Linux & SRE utilities for system health monitoring, log forensics, and endpoint probing.

## Tools

| Script | Status | Purpose |
| :--- | :--- | :--- |
| `scripts/sys_health_monitor.sh` | v0.3 | Checks RAM (`MemAvailable`), Disk (`df -P`), Inodes (`df -Pi`), and alerts with exit code `1` |
| `scripts/log_analyzer.sh` | v0.1 | Parses access logs for `4xx`/`5xx` spikes and top offending IPs |
| `scripts/endpoint_watchdog.py` | v0.1 | Probes HTTP endpoints for status code and response latency (`ms`) |

## Usage

~~~~bash
# 1. System Health Monitor (custom thresholds via env vars)
./scripts/sys_health_monitor.sh
DISK_THRESHOLD=80 INODE_THRESHOLD=80 ./scripts/sys_health_monitor.sh

# 2. Log Analyzer
./scripts/log_analyzer.sh samples/sample_access.log

# 3. Endpoint Watchdog
./scripts/endpoint_watchdog.py https://github.com
~~~~

## Lint & Verify

~~~~bash
shellcheck scripts/*.sh
python3 -m py_compile scripts/endpoint_watchdog.py
~~~~
