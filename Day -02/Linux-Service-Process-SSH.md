# Day 02 — Linux Service, Process & SSH Administration

## 1. Overview

Day 02 focused on Linux server administration using CentOS Stream 10. The practical exercises covered systemd service management, process monitoring, memory analysis, process termination, system logs, firewall inspection, and remote SSH connectivity.

**Lab Environment:**
- Operating System: CentOS Stream 10
- Server Hostname: `linux-server-01`
- Administrative User: `cloudadmin`
- Network Interface: `ens33`
- Server IP: `192.168.38.128`
- Virtualization: VMware Workstation
- Network Mode: NAT

## 2. Systemd Service Management

Used `systemctl` to inspect and manage Linux services.

Commands practiced:

```bash
systemctl status sshd
systemctl start sshd
systemctl stop sshd
systemctl restart sshd
systemctl enable sshd
systemctl is-active sshd
systemctl is-enabled sshd
```

**Key Concepts:**
- `active`: Service is currently running.
- `enabled`: Service is configured to start automatically during boot.
- `systemctl`: Command-line utility for managing systemd services.

## 3. Process Management

Practiced identifying and monitoring running processes.

Commands practiced:

```bash
top
ps aux
ps -ef
pgrep -a sshd
pidof httpd
ps -p 928 -o pid,ppid,user,stat,cmd
```

**Key Concepts:**
- PID: Process Identification Number.
- PPID: Parent Process Identification Number.
- VIRT: Virtual memory associated with a process.
- RES: Physical RAM occupied by a process.
- `top`: Real-time process monitoring.
- `ps`: Displays a snapshot of process information.

## 4. Memory Monitoring

Used the following command to inspect system memory:

```bash
free -h
```

Observed memory metrics:
- Total memory
- Used memory
- Free memory
- Available memory
- Swap memory

Learned that Linux uses memory for buffers and cache, which can be reclaimed when applications require it.

## 5. Process Termination and Signals

Created test processes using:

```bash
sleep 300 &
```

Identified their PIDs and practised terminating them.

**Graceful termination:**

```bash
kill -15 PID
```

**Forceful termination:**

```bash
kill -9 PID
```

**Key Concepts:**
- SIGTERM (15): Requests graceful process termination.
- SIGKILL (9): Forces immediate process termination.
- SIGTERM should generally be attempted before SIGKILL.

All termination exercises were performed on test `sleep` processes.

## 6. Linux Logs and Troubleshooting

Practised inspecting SSH service logs and system errors.

Commands practiced:

```bash
journalctl -u sshd
journalctl -u sshd -n 20
journalctl -u sshd -f
journalctl -p err -b
journalctl -u sshd --no-pager
systemctl --failed
```

**Key Concepts:**
- `journalctl`: Queries systemd journal logs.
- `-u`: Filters logs by service unit.
- `-n`: Displays the latest specified number of entries.
- `-f`: Follows new log entries.
- `-b`: Filters logs from the current boot.
- `--no-pager`: Displays output directly in the terminal.

## 7. SSH Configuration and Verification

Inspected the SSH server configuration:

```bash
sudo cat /etc/ssh/sshd_config
```

Validated SSH configuration syntax:

```bash
sudo sshd -t
```

Inspected effective SSH settings:

```bash
sudo sshd -T
```

Verified SSH authentication settings, including:
- Port
- PermitRootLogin
- PasswordAuthentication
- PubkeyAuthentication

## 8. Firewall Inspection

Inspected firewalld status and configuration.

Commands practiced:

```bash
sudo firewall-cmd --state
sudo firewall-cmd --list-all
sudo firewall-cmd --permanent --list-all
```

**Observations:**
- Active firewall zone: `public`
- Network interface: `ens33`
- SSH service was allowed in the runtime and permanent firewall configurations.

No firewall rules were modified during this exercise.

## 9. Remote SSH Connectivity

Successfully connected from Windows PowerShell to the CentOS Stream 10 server.

Connection command:

```powershell
ssh cloudadmin@192.168.38.128
```

Verified connectivity using:

```powershell
ping 192.168.38.128
```

**Remote verification commands:**

```bash
hostname
whoami
ip a
```

**Verified Results:**
- Hostname: `linux-server-01`
- User: `cloudadmin`
- Server IP: `192.168.38.128`
- SSH authentication: Password-based
- Remote shell access: Successful

## 10. Troubleshooting Scenarios Practiced

Investigated a hypothetical SSH connectivity failure by checking:

1. SSH service status.
2. SSH process and PID.
3. Listening port 22.
4. SSH configuration syntax.
5. SSH service logs.
6. Firewalld runtime and permanent configurations.
7. Host-to-VM network connectivity.
8. Actual remote SSH login.

## 11. Key Learnings

- Managing Linux services using systemd.
- Monitoring processes and memory consumption.
- Understanding PID and PPID.
- Using Linux signals for process termination.
- Analysing system logs using journalctl.
- Inspecting SSH configuration and authentication methods.
- Verifying firewall rules.
- Establishing remote SSH connectivity from Windows to Linux.

## 12. Practical Outcome

Successfully inspected and managed the SSH service, monitored Linux processes, analysed system logs, verified firewall configuration, and established remote SSH access from a Windows host to a CentOS Stream 10 virtual machine.

**Day 02 Status: Completed**

*Environment: Personal Linux administration and troubleshooting lab. These exercises simulate real-world administration scenarios and are not production deployment experience.*