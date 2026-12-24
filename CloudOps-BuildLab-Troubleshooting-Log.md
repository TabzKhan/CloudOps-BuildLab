# CloudOps BuildLab — Daily Troubleshooting Log

This file records the issues investigated during the lab, the commands used, the evidence found, and the final outcome.

---


# Daily Entries

## Day 1 — CentOS Stream 10 installation and server validation

**Date:** 2026-11-30  
**Area:** VM setup / Linux server basics

### Troubleshooting performed
- Validated the VM's hostname, network configuration, default route, and connectivity.
- Checked system memory and filesystem capacity.
- Confirmed the `cloudadmin` account and its sudo privileges.

### Commands used
- `hostname` — checked the configured hostname.
- `ip a` — inspected network interfaces and IP addresses.
- `ip route` — checked the routing table and default gateway.
- `ping` — tested network reachability.
- `free -h` — checked memory usage in human-readable units.
- `df -h` — checked filesystem space in human-readable units.
- `id` and `sudo -l` — checked account identity, groups, and sudo permissions.

### Outcome
CentOS Stream 10 was installed as `linux-server-01`. Network connectivity and the `cloudadmin` sudo account were validated.

**Root cause / lesson:** No specific fault was recorded for this day; these were baseline validation checks.

---

## Day 2 — Services, processes, SSH, and logs

**Date:** 2026-11-30  
**Area:** systemd / processes / SSH / firewall

### Troubleshooting performed
- Checked the SSH daemon's service state and listening port.
- Inspected running processes and system resource usage.
- Practised safely stopping a test process.
- Reviewed SSH and system logs.
- Verified that SSH was allowed through the firewall.
- Tested an SSH login from the Windows host.

### Commands used
- `systemctl status sshd` — checked the SSH service state.
- `ps -ef` and `ps aux` — inspected processes.
- `ss -tulnp` — inspected listening sockets and associated processes.
- `top` and `free -h` — inspected process and memory usage.
- `kill -15` — requested graceful termination of a test process.
- `journalctl -u sshd` — reviewed SSH service logs.
- `journalctl -p err -b` — checked error-priority journal entries from the current boot.
- `firewall-cmd` — inspected firewall configuration.
- `ssh cloudadmin@192.168.38.128` — tested remote login from Windows.

### Outcome
SSH was active, listening on port 22, and permitted by the firewall. Remote login from the Windows host succeeded.

**Root cause / lesson:** No unresolved SSH service fault was recorded. The exercise validated the service, firewall, and remote access path.

---

## Day 3 — Logs, Bash health-check script, and cron automation

**Date:** 2026-12-01  
**Area:** Linux logs / Bash / cron / output redirection

### Symptom investigated
The `health-check.log` file did not appear to update automatically when first checked. It was initially unclear whether the cron job was running.

### Checks and commands used

| Command or check | What it was used to establish |
|---|---|
| `systemctl status crond` | Confirmed whether the cron daemon was active and enabled. |
| `crontab -l` | Inspected the `cloudadmin` user's scheduled jobs. |
| `sudo journalctl -u crond --since "15 minutes ago" --no-pager` | Reviewed recent cron service journal entries. |
| `command -v date` | Found the absolute path `/usr/bin/date` for a controlled cron test. |
| `cat ~/CloudOps-BuildLab/logs/cron-test.log` | Verified that the temporary one-minute test job appended timestamps. |
| `ls -l ~/CloudOps-BuildLab/scripts/system-health.sh` | Checked that the script existed and had executable permissions. |
| `head -n 5 ~/CloudOps-BuildLab/scripts/system-health.sh` | Inspected the script's opening lines and Bash shebang. |
| Manual script execution with `>> ... 2>&1` | Confirmed that script output could be appended to the health-check log. |
| `tail -n 20 ~/CloudOps-BuildLab/logs/health-check.log` | Inspected recent health-check output. |
| `sudo grep 'system-health.sh' /var/log/cron` | Found cron `CMD` records showing the scheduled health-check command being launched. |

### Evidence observed
- `crond` showed `Active: active (running)` and was enabled.
- The temporary one-minute `/usr/bin/date` cron test wrote timestamps at successive minutes to `cron-test.log`.
- The health-check script existed, was executable, and began with `#!/bin/bash`.
- Running the script with output redirection populated `health-check.log`; the log contained the `HEALTH CHECK COMPLETE` marker.
- `/var/log/cron` showed repeated `CROND ... CMD (...)` records for `system-health.sh`.

### Outcome
Cron execution of the health-check command was confirmed by the `CMD` records. The temporary one-minute test entry was then removed, leaving the five-minute health-check job.

**Root cause:** The exact reason for the initial apparent lack of log updates was **not conclusively established**. The investigation proved that cron was active, the test job ran, the script worked manually with redirection, and cron launched the health-check command. Do not label this as a confirmed cron or script failure.

**Key lesson:** A cron `CMD` log entry proves that cron launched the command; it does not, by itself, prove that the command completed successfully. Check the target log and any captured errors as well.

---

## Day 3 – CPU Alert Logic Error and Failure Simulation

### Issue 1: CPU alert incorrectly reported normal

**Problem:**

During CPU stress testing, the server's 1-minute load average reached 2.27, but the monitoring script incorrectly reported normal CPU load.

**Investigation:**

Inspected the CPU alert section of `system-health.sh`.

Found a variable-name mismatch:

- AWK received the variable as `cpu_load`.
- The comparison expressions incorrectly referenced `load`.

Because `load` was not assigned, AWK treated it as zero in the numeric comparison. Consequently, the script incorrectly evaluated the normal-load condition as true.

**Root Cause:**

Inconsistent variable names in the AWK conditions.

**Correction:**

Changed both comparisons to use `cpu_load` consistently:

```bash
if awk -v cpu_load="$CPU_LOAD" 'BEGIN {exit !(cpu_load >= 2.0)}'; then
    echo "WARNING: High CPU load! $CPU_LOAD"
elif awk -v cpu_load="$CPU_LOAD" 'BEGIN {exit !(cpu_load < 2.0)}'; then
    echo "OK: CPU load is normal : $CPU_LOAD"
else
    echo "ERROR: Unable to check CPU load."
fi
```

**Verification:**

Executed the health-check script again and confirmed that it correctly reported normal CPU load when the server was under normal conditions.

---

### Issue 2: CPU resource pressure simulation

**Objective:**

Simulate high CPU usage and verify whether the monitoring script detects it.

**Test Command:**

```bash
for i in 1 2 3 4; do timeout 60s bash -c 'while :; do :; done' & done
```

**Command Explanation:**

- `for i in 1 2 3 4` – starts four repetitions.
- `timeout 60s` – limits each process to 60 seconds.
- `bash -c` – executes the supplied Bash command.
- `while :` – creates a continuously repeating loop.
- `do :` – executes the no-operation command repeatedly.
- `&` – runs each process in the background.
- `done` – closes the loop.

**Observations:**

- Four Bash processes consumed CPU resources.
- CPU user activity reached approximately 95.2%.
- 1-minute load average reached approximately 2.27 during the test.
- The monitoring script successfully generated:

```text
WARNING: High CPU load! 2.00
```

**Recovery Verification:**

The timeout mechanism automatically terminated the CPU-consuming processes after 60 seconds.

After the processes stopped:

- CPU load decreased.
- The monitoring script returned to normal status.
- Final observed 1-minute load average was 0.67.

```text
OK: CPU load is normal : 0.67
```

### Final Outcome

**Status: Successfully Resolved**

Successfully identified and corrected the CPU alert logic error, simulated high CPU resource pressure, verified automated warning generation, and confirmed recovery after the workload terminated.

**Key Learning:**

A script can execute without syntax errors but still produce incorrect results because of logical errors. Variable consistency, failure simulation, monitoring, and recovery verification are important parts of Linux system administration.

# Day 04 – Prometheus and Node Exporter Troubleshooting

## Issue 1: Node Exporter systemd service file problem

**Problem:** The Node Exporter service could not be enabled because the service file was initially created without the correct `.service` extension.

**Investigation:** Checked the service file location and filename.

**Solution:**

```bash
sudo mv /etc/systemd/system/node_exporter /etc/systemd/system/node_exporter.service
sudo systemctl daemon-reload
sudo systemctl enable node_exporter
sudo systemctl start node_exporter
```

**Learning:** Systemd service unit files should use the correct `.service` filename and systemd must reload its configuration after unit-file changes.

---

## Issue 2: Permission denied while downloading Prometheus

**Problem:** Attempted to download the Prometheus archive inside `/etc/prometheus` and received a permission-denied error.

**Root Cause:** The directory was owned by the Prometheus service account, and the current user did not have write permission.

**Solution:** Changed to the user's home monitoring directory and downloaded the archive there.

**Learning:** Download and extract software in a directory where your administrative user has write access. Copy the required files into system directories using `sudo`.

---

## Issue 3: Prometheus port 9090 already in use

**Problem:** Prometheus failed to start on its default port 9090.

**Investigation:**

```bash
sudo ss -tulnp | grep 9090
sudo systemctl list-sockets --all | grep 9090
```

**Root Cause:** Cockpit was already using port 9090 through its systemd socket.

**Solution:** Kept Cockpit running and configured Prometheus to use port 9091.

```bash
./prometheus --config.file=prometheus.yml --web.listen-address=:9091
```

**Learning:** Before starting a service, check whether its required port is already occupied. Avoid stopping unrelated services unnecessarily.

---

## Issue 4: Prometheus self-monitoring target showing DOWN

**Problem:** The Prometheus target initially showed DOWN on the Targets page.

**Root Cause:** The self-scrape configuration still pointed to `localhost:9090`, while Prometheus was running on port 9091.

**Solution:** Updated the Prometheus target in `prometheus.yml`:

```yaml
static_configs:
  - targets: ['localhost:9091']
```

Validated the configuration:

```bash
./promtool check config prometheus.yml
```

Restarted Prometheus and verified the target again.

**Result:** Prometheus and Node Exporter targets both showed UP.

**Learning:** The scrape target address and port must match the actual service endpoint.

---

## Issue 5: Firewall access for Prometheus

**Problem:** Prometheus needed to be accessible through the server's firewall on port 9091.

**Solution:**

```bash
sudo firewall-cmd --add-port=9091/tcp --permanent
sudo firewall-cmd --reload
```

**Result:** Port 9091 was permanently allowed through firewalld.

**Learning:** A service can be running correctly but still be inaccessible remotely if the firewall blocks its port.

---

## Day 04 – Final Troubleshooting Summary

During this practical, I learned how to:

- Troubleshoot systemd service unit files.
- Understand Linux directory permissions.
- Identify port conflicts using `ss`.
- Investigate systemd sockets.
- Change a service's listening port.
- Validate Prometheus configuration using Promtool.
- Troubleshoot incorrect scrape target addresses.
- Configure firewalld to allow monitoring traffic.

**Important:** Prometheus was running manually in the foreground during this lab. Configuring it as a systemd service remains pending.

## Day 5 — Grafana Troubleshooting

### Issue 1: Grafana was not reachable from the Windows host

**Symptom:** The browser displayed a connection timeout when accessing Grafana on port `3000`.

**Investigation:**
- Checked the Grafana service status.
- Checked the server's listening ports.
- Ran the diagnostic script to inspect the network interface and firewall configuration.
- Confirmed that Grafana was listening on port `3000`.

**Resolution:**
- Investigated the server IP address and firewall configuration.
- Retested access from the Windows host.
- Successfully opened the Grafana login page and dashboard.

### Issue 2: Prometheus data source connection refused

**Symptom:** Grafana reported that it could not connect to `http://localhost:9091/api/v1/query`.

**Investigation:**
- Checked whether Prometheus was listening on port `9091`.
- Checked the Prometheus systemd service.
- Found that the Prometheus service was not active during the failed connection test.

**Resolution:**
- Started the Prometheus service.
- Verified that the service was active.
- Retested the Prometheus data source in Grafana.
- Grafana successfully queried the Prometheus API.

### Lessons Learned

- A running Grafana service does not guarantee that its Prometheus data source is available.
- Grafana and Prometheus are separate services and must both be running.
- `localhost` in a Grafana data source refers to the machine where Grafana is running.
- Service status, listening ports, and connectivity should be checked when troubleshooting.

## Day 6 — Prometheus Alerting and Alertmanager

### 1. Alertmanager command not found
**Problem:** Alertmanager was not installed initially.

**Resolution:** Downloaded Alertmanager v0.35.1, extracted the archive and installed its binaries.

### 2. Alertmanager systemd service missing
**Problem:** The service unit did not initially exist.

**Resolution:** Created `/etc/systemd/system/alertmanager.service`, reloaded systemd and enabled the service.

### 3. Alertmanager browser access
**Problem:** Port 9093 was not initially allowed through firewalld.

**Resolution:** Added permanent TCP port 9093 and reloaded firewalld.

### 4. Prometheus was not connected to Alertmanager
**Problem:** Alertmanager target and rule file entries were commented out in `prometheus.yml`.

**Resolution:** Enabled the Alertmanager target and configured `/etc/prometheus/alert_rules.yml`.

### 5. CPU alert verification
**Test:** Generated controlled CPU load using `stress-ng`.

**Result:** Prometheus fired `HighCPUUsage` and Alertmanager received it. After the load ended, both systems showed no active alerts.

### Learning
A monitoring system must be tested through the full alert lifecycle, not just by checking whether its services are running.


## Day 7 — Monitoring Finalization

### 1. Service startup verification

**Check:** Verified automatic startup configuration for Prometheus, Node Exporter, Grafana and Alertmanager.

**Result:** All four services returned `enabled`.

### 2. Reboot verification

**Check:** Restarted the CentOS server.

**Result:** All four monitoring services returned `active` after reboot.

### 3. Monitoring API verification

**Check:** Tested Grafana health, Prometheus readiness and Node Exporter metrics endpoints.

**Result:** All endpoints responded successfully.

### 4. Dashboard persistence

**Check:** Opened the Grafana dashboard after reboot.

**Result:** All six monitoring panels remained available.

### 5. Alert rule persistence

**Check:** Opened the Prometheus Alerts page after reboot.

**Result:** HighCPUUsage, HighMemoryUsage and HighDiskUsage were loaded.

### Learning

Service availability, automatic startup, data persistence and post-reboot verification are important parts of reliable Linux server administration.


# Day 08 – Troubleshooting Log

This file records issues, command mistakes, diagnostic steps and lessons learned during Day 08 of CloudOps-BuildLab.

## 1. SELinux Command Typo

**Issue:** Initially entered:

```bash
getenforce
```

incorrectly as:

```bash
getenforce
```

with a typing error in the command.

**Resolution:** Re-entered the correct command:

```bash
getenforce
```

**Result:** `Enforcing`

**Lesson:** Verify command spelling before troubleshooting a missing command.

## 2. Ansible Inventory Validation

**Task:** Validate the localhost inventory.

```bash
ansible-inventory -i inventory --list
```

**Result:** Inventory successfully identified `localhost` under the `linux_servers` group.

**Lesson:** Validate inventory structure before executing playbooks.

## 3. Ansible Connectivity Test

**Command:**

```bash
ansible all -i inventory -m ansible.builtin.ping
```

**Result:**

```text
localhost | SUCCESS
"ping": "pong"
```

**Lesson:** Ansible's ping module tests Ansible connectivity and Python availability. It is not the same as the network ICMP ping command.

## 4. Application Directory Permission Issue

**Issue:** Ansible initially encountered:

```text
Permission denied: /opt/cloudops
```

**Cause:** The playbook attempted to create an application directory under `/opt`, which requires elevated privileges.

**Resolution:** Used:

```yaml
become: true
```

and executed the playbook with:

```bash
ansible-playbook -i inventory directory-management.yml -K
```

**Lesson:** Use privilege escalation when managing protected system directories.

## 5. Ansible Module Execution Failure

**Issue:** An Ansible playbook encountered a module execution error involving `ansible.legacy.setup`.

**Diagnostic information:** The error indicated a module execution failure rather than a simple connectivity failure.

**Resolution:** Re-ran the playbook with privilege escalation and verified the result. The subsequent playbook tasks completed successfully.

**Lesson:** When a playbook fails, inspect the exact failed task and error message. Do not assume every Ansible failure is an SSH or connectivity issue.

## 6. Ansible Idempotency Verification

**Test:** Executed a playbook again after the desired configuration was already present.

**Result:**

```text
changed=0
failed=0
```

**Lesson:** Ansible is designed to maintain a desired state. Repeated execution should not make unnecessary changes.

## 7. Handler Execution Verification

**Task:** Demonstrated a handler that restarts Node Exporter when its associated file task changes.

**Result:** Handler executed successfully, and Node Exporter returned to an active state.

**Lesson:** Handlers are useful for restarting or reloading services only when a relevant configuration task reports a change.

## 8. Final Service Verification

**Commands:**

```bash
systemctl is-active node_exporter prometheus alertmanager grafana-server

systemctl is-enabled node_exporter prometheus alertmanager grafana-server
```

**Result:** All four services were active and enabled.

**Ansible recap:**

```text
ok=5
changed=0
unreachable=0
failed=0
```

**Lesson:** Always verify the actual service state after automation rather than relying only on a successful playbook execution.

---

## Day 08 – Lessons Learned

1. SSH security settings should be verified using `sshd -T`.
2. SELinux should remain enabled and enforcing.
3. Firewalld should expose only the required ports.
4. Ansible inventory must be validated before automation.
5. Privilege escalation is necessary for protected system paths.
6. The copy and file modules manage files, directories and permissions.
7. Handlers execute when notified by changed tasks.
8. Idempotency helps prevent unnecessary configuration changes.
9. Service status should be independently verified.

# Day 9 – Troubleshooting Log

## 1. Ansible YAML Syntax Error

**Problem:** Ansible reported errors such as:

```text
A playbook must be a list of plays
```

**Cause:** Incorrect YAML structure and indentation in the playbook.

**Resolution:**
- Reviewed the complete YAML file.
- Corrected the playbook structure.
- Ensured tasks were nested under the play.

**Lesson:** YAML indentation determines the structure of an Ansible playbook.

## 2. Ansible Archive Module Error

**Problem:** Ansible reported that it could not resolve the archive module.

**Cause:** Incorrect module declaration or syntax.

**Resolution:** Used the fully qualified module name:

```yaml
ansible.builtin.archive:
```

**Lesson:** Fully qualified Ansible module names help avoid module resolution problems.

## 3. Sudo Password Error

**Problem:**

```text
sudo: a password is required
```

**Cause:** The playbook used privilege escalation through `become: true`, but the sudo password was not supplied.

**Resolution:**

```bash
ansible-playbook -i localhost, backup.yml -K
```

**Lesson:**
- `-k` requests an SSH connection password.
- `-K` requests a privilege escalation (sudo) password.

## 4. Backup Archive Verification

**Problem:** Needed to confirm that the generated backup archive was valid.

**Resolution:**

```bash
tar -tzf "$latest"
gzip -t "$latest"
sha256sum "$latest"
```

**Result:** Archive contents were readable, gzip integrity test passed and a SHA-256 checksum was generated.

## 5. Restore Verification

**Problem:** Needed to confirm that restored configuration files were identical to the originals.

**Resolution:** Compared SHA-256 hashes of the original and restored files.

**Result:** Both pairs of hashes matched.

## Key Lessons

1. YAML indentation is important in Ansible.
2. Use the correct Ansible module names.
3. Understand the difference between SSH and sudo password options.
4. Always verify backup archives.
5. A backup should be tested through an actual restore.
6. SHA-256 checksums help verify file integrity.
7. Restore into a test directory before touching production configuration.

**Final Status:** Issues resolved and backup/restore verification successful.

## Day 10 – Advanced Ansible Troubleshooting Log

### 1. Reserved variable name warning

**Issue:** Ansible displayed a warning about using `environment` as a variable name.

**Learning:** Some names have special meanings in Ansible. Reusing reserved names can cause unexpected behavior.

**Lesson:** Use descriptive custom variable names, such as `app_environment`, instead of names that conflict with Ansible keywords.

### 2. Conditional task skipped

**Observation:** The memory condition task was skipped during playbook execution.

**Reason:** The condition was not satisfied by the server's available memory.

**Resolution:** No fix was required for the test. The skipped result demonstrated that Ansible conditionals were working.

### 3. Ansible Vault decryption issue

**Observed error:**

`Attempting to decrypt but no vault secrets found`

**Possible causes to investigate:**
- The target file may not have been encrypted.
- The wrong file may have been selected.
- The Vault password may not match the encrypted file.
- The file may contain plaintext rather than Ansible Vault encrypted content.

**Validation commands:**

```bash
ansible-vault view vault.yml
ansible-vault encrypt vault.yml
ansible-playbook -i localhost, vault-demo.yml --ask-vault-pass
```

Use `ansible-vault encrypt` only when the file is not already encrypted. Do not overwrite an existing encrypted file without checking it first.

### 4. Role deployment verification

**Observation:** The role playbook created application configuration and log files under `/opt/cloudops/role-demo/`.

**Validation command:**

```bash
ls -l /opt/cloudops/role-demo/
```

**Result:** The generated files were visible in the directory listing.

### 5. General validation

The demonstrated playbooks completed without failed tasks in the submitted terminal evidence.

### Lessons Learned

- Pay attention to Ansible warnings.
- A skipped task is not necessarily a failure.
- Check whether a Vault file is encrypted before attempting decryption.
- Use roles to organize reusable automation.
- Validate generated files after running deployment playbooks.

### Day 10 Status

Advanced Ansible practical exercises completed. Documentation and screenshot evidence prepared for GitHub review.

# Day 11 – Troubleshooting Log

## CloudOps BuildLab

This document records the practical issues encountered during the multi-tier application deployment and the troubleshooting approaches used to resolve them.

### Issue 1: Apache and Nginx Port Conflict

**Problem:** Both web servers initially attempted to use port 80.

**Cause:** Two services cannot independently bind to the same IP address and port.

**Resolution:**
- Kept Nginx on port 80.
- Changed Apache to listen on port 8080.
- Verified Apache configuration.

Commands:

```bash
sudo httpd -t
sudo systemctl restart httpd
```

### Issue 2: Apache ServerName Warning

**Problem:** Apache displayed an AH00558 ServerName warning.

**Resolution:**

```bash
echo "ServerName localhost" | sudo tee /etc/httpd/conf.d/servername.conf
sudo systemctl restart httpd
```

### Issue 3: SELinux and Reverse Proxy Connectivity

**Problem:** Web-server proxy communication required permission to establish network connections.

**Resolution:**

```bash
sudo setsebool -P httpd_can_network_connect 1
```

This enabled the persistent SELinux boolean required for the proxy connection.

### Issue 4: Gunicorn systemd Service Failed with 203/EXEC

**Problem:** The Gunicorn systemd service failed to execute.

**Observed error:**

```text
Failed at step EXEC spawning:
Permission denied
```

**Investigation:**
- Checked executable permissions.
- Checked the Gunicorn executable path.
- Inspected SELinux file-context labels.
- Found that files under the Python virtual environment's `venv/bin` directory had restrictive `user_home_t` labels.

**Resolution:**

```bash
sudo semanage fcontext -a -t bin_t '/home/cloudadmin/cloudops-python-app/venv/bin(/.*)?'
sudo restorecon -Rv /home/cloudadmin/cloudops-python-app/venv/bin
sudo systemctl restart cloudops-flask
```

**Result:** Gunicorn successfully started under systemd while SELinux remained enforcing.

### Issue 5: Ansible Vault Syntax Check

**Problem:** The encrypted Vault variables file could not be decrypted during a syntax check without supplying the Vault password.

**Resolution:**

```bash
ansible-playbook --syntax-check --ask-vault-pass vault-demo.yml
```

The syntax check completed successfully after providing the Vault password.

### Issue 6: Gunicorn Process Failure and Recovery

**Test:** Deliberately terminated the Gunicorn service process.

```bash
sudo systemctl kill --signal=SIGKILL cloudops-flask
```

**Verification:**

```bash
sudo systemctl status cloudops-flask --no-pager
curl -I http://127.0.0.1:5000
```

**Result:** systemd restarted Gunicorn automatically and the application returned HTTP 200 OK.

### Issue 7: Browser Favicon 404

**Observation:** Browser requests for `favicon.ico` returned HTTP 404.

**Explanation:** The application did not have a favicon file configured. This did not affect the employee dashboard or its database connectivity.

### Final Verification

After rebooting the CentOS server:

```bash
sudo systemctl is-active nginx
sudo systemctl is-active httpd
sudo systemctl is-active mariadb
sudo systemctl is-active cloudops-flask
```

All four services returned `active`.

The services were also verified as enabled at boot.

The application endpoints returned HTTP 200 OK on ports 80, 8080 and 5000.

## Lessons Learned

1. Two web servers cannot bind to the same IP address and port.
2. Reverse proxies allow multiple application layers to communicate.
3. SELinux can block execution even when ordinary Linux file permissions appear correct.
4. systemd can automatically recover services when configured with `Restart=always`.
5. Journal logs and web-server logs are essential troubleshooting tools.
6. Reboot testing helps verify service persistence.

# Day 12 – Troubleshooting Log

## 1. HAProxy Configuration Validation

**Issue:** HAProxy configuration validation initially appeared to produce no output.

**Diagnosis:** Checked the configuration file and its exit status.

**Resolution:** `sudo haproxy -c -f /etc/haproxy/haproxy.cfg` returned exit code 0, confirming successful validation.

## 2. Backend Connectivity

**Verification:** Tested both backend servers using curl.

**Result:** Both CentOS and Ubuntu returned HTTP 200 responses.

## 3. Backend Failure Simulation

**Test:** Stopped Nginx on Ubuntu.

**Result:** HAProxy detected the failed backend and continued serving requests through CentOS.

## 4. Backend Recovery

**Resolution:** Restarted Nginx on Ubuntu.

**Result:** Ubuntu became healthy again and resumed receiving requests.

## 5. HAProxy Statistics Dashboard

**Configuration:** Enabled the HAProxy statistics page on port 8404 with HTTP authentication.

**Verification:** Accessed the dashboard through the browser and observed frontend and backend status.

## Lessons Learned

- Validate configurations before restarting services.
- Use health checks to detect unavailable backends.
- Keep management dashboards restricted to trusted networks.
- Test both failure and recovery scenarios.



# Day 13 — Troubleshooting Log

## 1. HAProxy backend health monitoring

**Observation:** Backend health needed to be monitored so that traffic would not be sent to an unavailable server.

**Solution:** Configured HTTP health checks using `option httpchk GET /` and adjusted the check interval and failure/recovery thresholds.

## 2. Ubuntu backend failure simulation

**Problem simulated:** Ubuntu Nginx was stopped intentionally.

**Observation:** HAProxy detected the Ubuntu backend as DOWN and continued forwarding requests to the healthy CentOS backend.

**Resolution:** No manual load-balancer intervention was required.

## 3. Ubuntu backend recovery

**Problem:** The Ubuntu backend was unavailable after the failure simulation.

**Resolution:** Restarted Nginx on Ubuntu. HAProxy detected successful health checks and marked the backend UP again.

## 4. HAProxy configuration validation

**Command used:**

```bash
sudo haproxy -c -V -f /etc/haproxy/haproxy.cfg
```

**Purpose:** Validated the HAProxy configuration before restarting the service.

**Result:** HAProxy reported that the configuration file was valid.

## 5. HAProxy service verification

**Commands used:**

```bash
sudo systemctl status haproxy --no-pager
sudo systemctl restart haproxy
```

**Purpose:** Checked and restarted the HAProxy service after configuration changes.

**Result:** HAProxy was confirmed active and running.

## Lessons Learned

- Health checks help identify unavailable backend servers.
- Automatic failover reduces service disruption.
- Recovery checks allow a healthy backend to rejoin the load-balancing pool.
- HAProxy statistics provide useful operational visibility.
- Configuration validation should be performed before applying changes.

## Day 14 – Final Integration

- Verified Linux server resources and network connectivity.
- Verified application services and database connectivity.
- Verified Nginx, Apache and Gunicorn application flow.
- Verified Prometheus, Grafana and Alertmanager health.
- Reviewed firewall rules and restricted unnecessary exposed ports.
- Completed the final architecture documentation.

### Pending / Known Issues
- Investigate failed mnt-vmblock.mount and mcelog.service units.
- Cloudflare Tunnel deployment remains postponed.
