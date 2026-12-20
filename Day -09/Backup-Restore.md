# Day 9 – Automated Linux Backup and Restore System

## Project Overview

Built an automated Linux backup and restore workflow using Ansible, rsync, tar, gzip and SHA-256 checksums.

The project demonstrates how Linux configuration files can be backed up, transferred, compressed, verified and restored safely.

## Lab Environment

- Linux Server: CentOS Stream 10
- Backup Client: Ubuntu
- Automation: Ansible
- File Transfer: rsync over SSH
- Backup Format: `.tar.gz`
- Integrity Verification: SHA-256

## Architecture

```text
CentOS Linux Server
       |
       | Configuration files
       v
Ansible Backup Playbook
       |
       v
Timestamped .tar.gz Archive
       |
       v
Backup Verification
       |
       v
Restore Test Directory
       |
       v
SHA-256 Comparison
```

## Practical Tasks Completed

### 1. File Transfer with rsync

Transferred files from CentOS to an Ubuntu machine using rsync over SSH.

```bash
rsync -avz ~/Day9-Rsync/source/ tabz@192.168.238.128:~/CloudOps-Remote-Backup/
```

Repeated the command after modifying a source file to demonstrate incremental file transfer.

### 2. Automated Backup with Ansible

Created an Ansible playbook to:

- Create a backup directory.
- Generate a timestamped backup filename.
- Archive Prometheus configuration files.
- Compress the archive using gzip.
- Set backup file ownership.

Files backed up:

- `/etc/prometheus/prometheus.yml`
- `/etc/prometheus/alert_rules.yml`

### 3. Backup Archive Verification

Used the following commands:

```bash
tar -tzf "$latest"
gzip -t "$latest"
sha256sum "$latest"
```

These commands list archive contents, test gzip integrity and generate a SHA-256 checksum.

### 4. Restore Testing

Extracted the archive into a separate test directory without modifying the live Prometheus configuration.

```bash
mkdir -p ~/Day9-Restore-Test
tar -xzf "$latest" -C ~/Day9-Restore-Test
```

### 5. SHA-256 Verification

Compared the original configuration files against their restored copies.

```bash
sha256sum /etc/prometheus/prometheus.yml ~/Day9-Restore-Test/etc/prometheus/prometheus.yml

sha256sum /etc/prometheus/alert_rules.yml ~/Day9-Restore-Test/etc/prometheus/alert_rules.yml
```

Both comparisons produced matching hashes, confirming successful restoration.

## Ansible Execution

Executed the backup playbook:

```bash
ansible-playbook -i localhost, backup.yml -K
```

The playbook completed successfully with:

- Failed: 0
- Unreachable: 0
- Changed: 2
- OK: 4

## Learning Outcomes

- Understood full, incremental and differential backups.
- Learned rsync file synchronization.
- Automated backups using Ansible.
- Created timestamped compressed archives.
- Verified archive integrity.
- Generated SHA-256 checksums.
- Practiced safe file restoration.
- Verified restored data against original files.

## Conclusion

Successfully implemented and tested an automated Linux backup and restore workflow. The project demonstrates practical backup automation, data integrity verification and recovery procedures.

**Project Status:** Practical implementation completed.