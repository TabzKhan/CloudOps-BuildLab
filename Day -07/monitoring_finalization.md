# Day 7 — Monitoring Project Finalization and Verification

## Objective

Finalize the Linux Server Monitoring project and verify service availability, dashboard persistence, alert rules, and automatic service startup after reboot.

## Monitoring Architecture

```text
Linux Server
    |
    v
Node Exporter (9100)
    |
    v
Prometheus (9091)
    |
    +------> Grafana (3000)
    |
    +------> Alertmanager (9093)
```

## Tasks Completed

### 1. Monitoring Service Health Check

Verified the following services:

| Service | Port | Status |
|---|---:|---|
| Prometheus | 9091 | Active |
| Node Exporter | 9100 | Active |
| Grafana | 3000 | Active |
| Alertmanager | 9093 | Active |

### 2. Grafana Dashboard Finalization

Reviewed the Linux Server Monitoring Dashboard containing six panels:

1. CPU Usage
2. Memory Usage
3. Disk Usage
4. Network Download
5. Network Upload
6. System Load

Configured disk usage thresholds:

- Green: Below 80%
- Yellow: 80–89%
- Red: 90% and above

Dashboard refresh interval: 10 seconds.

### 3. Automatic Service Startup

Verified all four services were enabled:

```bash
systemctl is-enabled prometheus
systemctl is-enabled node_exporter
systemctl is-enabled grafana-server
systemctl is-enabled alertmanager
```

All four returned `enabled`.

### 4. Reboot Verification

Restarted the CentOS server and checked the service states.

```bash
systemctl is-active prometheus
systemctl is-active node_exporter
systemctl is-active grafana-server
systemctl is-active alertmanager
```

All four services returned `active` after reboot.

### 5. Post-Reboot Verification

Verified:

- Grafana health API responded successfully.
- Prometheus readiness endpoint returned `Prometheus Server is Ready`.
- Node Exporter exposed system metrics.
- Prometheus discovered its monitoring targets.
- Grafana dashboard remained available after reboot.
- Three Prometheus alert rules remained loaded.

## Key Commands Learned

| Command | Purpose |
|---|---|
| `systemctl is-active` | Checks whether a service is running |
| `systemctl is-enabled` | Checks automatic startup configuration |
| `curl` | Tests HTTP endpoints and APIs |
| `ss -lntp` | Checks listening TCP ports |
| `getenforce` | Displays SELinux enforcement mode |
| `promtool check rules` | Validates Prometheus alert rules |

## Final Outcome

Successfully finalized the Linux Server Monitoring project using Prometheus, Node Exporter, Grafana, and Alertmanager.

Verified monitoring service health, dashboard persistence, alert rule availability, and automatic service startup following a server reboot.

## Skills Demonstrated

- Linux system administration
- Monitoring and observability
- Prometheus and PromQL
- Grafana dashboard configuration
- Alertmanager integration
- systemd service management
- Linux troubleshooting
- Service persistence and reboot verification