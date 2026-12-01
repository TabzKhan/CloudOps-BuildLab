# Day 03 – Linux System Monitoring and Bash Automation

## Objective

Build a Bash-based Linux server health-check script to monitor system resources and identify potential resource issues.

## Topics Covered

- Linux system log investigation
- Bash scripting fundamentals
- For loops and while loops
- Shell variables and arithmetic
- AWK and conditional statements
- CPU load monitoring
- Memory monitoring
- Disk usage monitoring
- Cron job automation
- CPU stress simulation and recovery verification

## Project Implementation

Created an automated health-check script named `system-health.sh`.

The script monitors:

1. Hostname
2. System uptime
3. Memory usage
4. Disk usage
5. CPU load average

It generates warning messages when configured resource thresholds are reached.

## Automation

Configured a cron job to execute the health-check script every five minutes and append its output to a log file.

## Failure Simulation

Created four controlled CPU-consuming background processes with a 60-second timeout.

Observed CPU activity using `top` and monitored load average through `/proc/loadavg`.

## Monitoring Results

| Resource | Observed result |
|---|---|
| Memory | 16% |
| Disk | 7% |
| CPU load during stress | 2.00 and above |
| CPU alert | High CPU warning triggered |
| CPU load after recovery | 0.67 |
| Recovery alert | Normal |

## Troubleshooting

Identified and corrected an AWK variable-name mismatch that caused the CPU alert to report an incorrect normal status.

The issue and its resolution are documented in the main CloudOps BuildLab Troubleshooting Log.

## Outcome

Successfully developed and tested a Linux server health-check script, automated its execution using cron, simulated CPU resource pressure, verified alert generation, and confirmed recovery.

## Environment

- OS: CentOS Stream 10
- Virtualization: VMware Workstation
- VM: Linux-Server-01
- RAM: 3 GB
- CPU: 2 cores
- Network: NAT

