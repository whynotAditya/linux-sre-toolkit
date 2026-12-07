# linux-sre-toolkit

Lightweight Linux & SRE utilities for system health monitoring, log forensics, and endpoint probing.

## Tools

| Script | Status | Purpose |
| :--- | :--- | :--- |
| `scripts/sys_health_monitor.sh` | v0.1 | Checks RAM (`MemAvailable`) and root Disk usage (`/`) |
| `scripts/log_analyzer.sh` | Planned | Parses web/API logs for `4xx`/`5xx` spikes and top IPs |
| `scripts/endpoint_watchdog.py` | Planned | Concurrent endpoint latency and SSL expiry checker |

## Usage

~~~~bash
chmod +x scripts/sys_health_monitor.sh
./scripts/sys_health_monitor.sh
~~~~

## Lint

~~~~bash
shellcheck scripts/*.sh
~~~~
