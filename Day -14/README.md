# Day 14 – Final Integration & Project Completion

## Overview
Day 14 focuses on bringing the CloudOps-BuildLab project together, verifying the deployed services, reviewing monitoring and security, and preparing the final project documentation.

## Infrastructure

| Server | IP Address | Role |
|---|---|---|
| Linux-Server-01 | 192.168.238.129 | Application, database and monitoring |
| Ubuntu Backend | 192.168.238.128 | Secondary backend |
| Linux-Server-02 | 192.168.238.130 | HAProxy load balancer |

## Application Architecture

The Employee Dashboard uses the following application flow:

```text
User Browser
     |
   Nginx
     |
   Apache
     |
   Gunicorn
     |
    Flask
     |
   MariaDB
```

The dashboard retrieves employee records from the `cloudops_db` database.

## Monitoring Stack

- **Prometheus:** Collects and monitors system metrics.
- **Grafana:** Provides monitoring dashboards and visualisation.
- **Alertmanager:** Handles Prometheus alerts.
- **Node Exporter:** Exposes Linux system metrics.

## Load Balancing

HAProxy runs on Linux-Server-02 and distributes traffic across the configured backend servers.

Previously tested capabilities include:
- Backend health checks.
- Backend failure detection.
- Traffic failover.
- Backend recovery detection.

## Security Review

- Reviewed firewalld configuration.
- Retained required HTTP and SSH access.
- Removed unnecessary firewall allowances for ports 9091 and 9093.
- Reviewed service listening ports.
- Grafana access remains protected by its login interface.

**Note:** Cloudflare Tunnel and public deployment are postponed and are not included as completed work.

## Final Verification

The following components were reviewed during final integration:

- Linux server health and resource utilisation.
- Network connectivity and IP configuration.
- Nginx and Apache services.
- Gunicorn and Flask application.
- MariaDB database connectivity.
- Prometheus health.
- Grafana health.
- Alertmanager health.
- HAProxy backend failover and recovery.

## Project Evidence

Important screenshots are stored in:

`Day-14/Screenshots/`

The editable architecture diagram and PNG export are stored in:

`Architecture/`

## Known Issues

- `mnt-vmblock.mount` and `mcelog.service` appeared in the failed systemd service check and require separate investigation.
- Cloudflare Tunnel deployment remains postponed.

## Outcome

Day 14 consolidates the practical work completed in CloudOps-BuildLab into a documented multi-server Cloud/DevOps lab.

The project demonstrates hands-on experience with Linux administration, reverse proxying, application deployment, databases, load balancing, monitoring and basic security review.

---

**Project:** CloudOps-BuildLab  
**Phase:** Day 14 – Final Integration & Project Completion  
**Environment:** VMware lab with CentOS Stream 10 and Ubuntu backend