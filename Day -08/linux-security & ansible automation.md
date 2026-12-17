# Day 08 – Linux Security & Ansible Automation

## Overview

Day 08 focused on Linux server security and introductory Ansible automation using CentOS Stream 10.

The practical work covered SSH hardening, firewalld, SELinux, Ansible inventory, playbooks, file management, permissions, handlers and systemd service management.

## Environment

| Component | Details |
|---|---|
| Operating System | CentOS Stream 10 |
| Hostname | linux-server-01 |
| User | cloudadmin |
| Automation Tool | Ansible |
| Lab Type | VMware Virtual Machine |
| Inventory | localhost |
| Configuration Management | Ansible Playbooks |

## 1. SSH Hardening

Verified SSH server configuration:

```bash
sudo sshd -T | grep -E '^(permitrootlogin|pubkeyauthentication|passwordauthentication)'
```

Verified settings:

```text
permitrootlogin no
pubkeyauthentication yes
passwordauthentication no
```

### What these settings mean

- Root login over SSH is disabled.
- Public-key authentication is enabled.
- Password authentication over SSH is disabled.

## 2. Firewall Management

Commands used:

```bash
sudo firewall-cmd --list-all
sudo firewall-cmd --list-ports
sudo firewall-cmd --query-port=9100/tcp
```

Verified allowed ports:

- 3000/tcp – Grafana
- 9091/tcp – Prometheus
- 9093/tcp – Alertmanager

Node Exporter uses port 9100 locally. It was not opened externally.

## 3. SELinux Verification

Commands:

```bash
getenforce
sestatus
sudo cat /etc/selinux/config
```

Verified configuration:

- SELinux status: Enabled
- Current mode: Enforcing
- Policy: Targeted
- Configuration: `SELINUX=enforcing`
- Policy type: `SELINUXTYPE=targeted`

SELinux remains enabled and enforcing.

## 4. Ansible Installation and Verification

Installed Ansible and verified its version:

```bash
ansible --version
```

Created the lab directory and inventory:

```bash
mkdir -p ~/ansible-lab
cd ~/ansible-lab
```

Inventory:

```ini
[linux_servers]
localhost ansible_connection=local
```

Validated the inventory:

```bash
ansible-inventory -i inventory --list
```

Tested connectivity:

```bash
ansible all -i inventory -m ansible.builtin.ping
```

Expected result:

```text
localhost | SUCCESS => {
    "changed": false,
    "ping": "pong"
}
```

## 5. First Ansible Playbook

Created a playbook to retrieve system information and create a test file.

Executed:

```bash
ansible-playbook -i inventory first-playbook.yml
```

Successfully retrieved:

- Server hostname
- Operating system information
- System facts

## 6. Ansible File Management

Used the `ansible.builtin.copy` module to create:

`/opt/cloudops/app.conf`

Content:

```text
Application: CloudOps
Environment: Production
Monitoring: Enabled
```

Ownership:

- Owner: cloudadmin
- Group: cloudadmin
- Permissions: 0640

Verification:

```bash
cat /opt/cloudops/app.conf
ls -l /opt/cloudops/app.conf
```

## 7. Ansible File Module and Permissions

Created the application logs directory:

`/opt/cloudops/logs`

Configured permissions:

- Logs directory: 0750
- Configuration file: 0640

Verification:

```bash
ls -ld /opt/cloudops/logs
ls -l /opt/cloudops/app.conf
```

## 8. Ansible Handlers

Created a handler demonstration playbook.

The playbook:

1. Created `/opt/cloudops/handler-test.txt`.
2. Notified the `Restart Node Exporter` handler.
3. Restarted Node Exporter after the file task changed.

Verified:

```bash
systemctl status node_exporter --no-pager
cat /opt/cloudops/handler-test.txt
```

Node Exporter was active and running after the handler executed.

## 9. Ansible Service Management

Created a service-management playbook to ensure the following services were running and enabled:

| Service | Service name |
|---|---|
| Node Exporter | node_exporter |
| Prometheus | prometheus |
| Alertmanager | alertmanager |
| Grafana | grafana-server |

Executed:

```bash
ansible-playbook -i inventory service-management.yml -K
```

Verified:

```bash
systemctl is-active node_exporter prometheus alertmanager grafana-server

systemctl is-enabled node_exporter prometheus alertmanager grafana-server
```

All four services returned:

- `active`
- `enabled`

Ansible recap:

```text
ok=5
changed=0
unreachable=0
failed=0
```

## 10. Key Concepts Learned

| Concept | What I learned |
|---|---|
| SSH hardening | Secure remote login configuration |
| Firewalld | Manage network access through firewall rules |
| SELinux | Enforce mandatory access control |
| Inventory | Define managed hosts |
| Playbook | Automate administrative tasks |
| Idempotency | Repeated execution maintains the desired state |
| Copy module | Create files and manage their content |
| File module | Manage directories, ownership and permissions |
| Handler | Run a task when notified by another task |
| Service module | Manage systemd services |

## Day 08 Outcome

Successfully completed practical exercises covering Linux security and Ansible automation.

The monitoring stack services were verified as active and enabled.

The lab now includes reusable Ansible playbooks for file management, permissions, handlers and service management.

## Next Step

Day 09 – Backups, restoration and further Ansible automation.

---

**Project:** CloudOps-BuildLab  
**Day:** 08  
**Platform:** CentOS Stream 10 / VMware