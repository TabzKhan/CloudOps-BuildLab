# Day 6 — Prometheus Alerting and Alertmanager

## Objective
Configure Prometheus alert rules, integrate Alertmanager, and verify alert detection and recovery through a controlled CPU stress test.

## Architecture

Node Exporter → Prometheus → Alertmanager

- Node Exporter collects Linux system metrics.
- Prometheus scrapes metrics and evaluates alert rules.
- Alertmanager receives and manages firing alerts.

## Implementation

1. Installed Alertmanager v0.35.1.
2. Created a dedicated `alertmanager` system user.
3. Configured Alertmanager as a systemd service.
4. Opened TCP port 9093 in firewalld.
5. Configured Prometheus to communicate with Alertmanager at `localhost:9093`.
6. Created and validated CPU, memory and disk alert rules.
7. Verified the integration with a temporary `Day6TestAlert`.
8. Removed the temporary test alert after successful delivery.

## Alert Rules

| Alert | Condition | Duration |
|---|---|---|
| HighCPUUsage | CPU above 85% | 2 minutes |
| HighMemoryUsage | Memory above 85% | 2 minutes |
| HighDiskUsage | Root filesystem above 85% | 2 minutes |

## CPU Failure Simulation

Used `stress-ng` to generate CPU load with two CPU workers for four minutes.

### Observed results

- Prometheus detected CPU usage above 85%.
- `HighCPUUsage` entered the firing state.
- Alertmanager received the warning alert.
- After the stress test ended, CPU usage decreased.
- Prometheus and Alertmanager both showed no active alerts.

## Validation

- Prometheus configuration validated using `promtool`.
- Four initial rules validated successfully.
- Prometheus service active.
- Alertmanager service active.
- Alertmanager integration discovered successfully.
- Test alert received successfully.
- Real CPU alert and recovery verified.

## Learning Outcomes

- Prometheus alert rules
- Alertmanager integration
- PromQL alert expressions
- Linux systemd services
- Firewall port configuration
- CPU stress testing
- Alert lifecycle: firing and recovery

## Conclusion

Successfully implemented and tested a Linux monitoring and alerting pipeline using Prometheus, Node Exporter and Alertmanager.