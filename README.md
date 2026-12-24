# 🚀 CloudOps BuildLab
### Building Real-World Linux Infrastructure | Cloud | DevOps

**A Hands-on Infrastructure Engineering Portfolio**

Welcome to **CloudOps BuildLab**, my practical engineering journey toward becoming a Cloud/DevOps Engineer.

This repository documents my hands-on experience designing, deploying, configuring, monitoring, securing and troubleshooting Linux-based infrastructure.

Rather than focusing only on theoretical concepts, I use virtual machines and real-world engineering scenarios to build infrastructure, simulate failures, automate tasks and understand how production environments operate.

---

## 📌 Project Overview

CloudOps BuildLab is an integrated multi-server infrastructure lab that brings together Linux administration, networking, web services, application deployment, databases, load balancing, monitoring, alerting and automation.

The objective is to develop practical skills in managing reliable, scalable and maintainable infrastructure.

### Key Engineering Areas

- Linux System Administration
- Network Configuration and Troubleshooting
- Web Server Administration
- Python Flask Application Deployment
- Database Administration
- Load Balancing and High Availability
- Infrastructure Monitoring and Alerting
- Backup and Disaster Recovery
- Automation and Configuration Management
- Cloud and DevOps Fundamentals

---

## 🏗️ Infrastructure Architecture

### Lab Environment

| Component | Configuration |
|---|---|
| Host Operating System | Windows |
| Virtualization | VMware Workstation |
| Linux Distribution | CentOS Stream 10 |
| Secondary OS | Ubuntu |
| Primary Server | Linux-Server-01 |
| CPU | 2 Cores |
| RAM | 3 GB |
| Storage | 30 GB |
| Network | NAT |

### Server Infrastructure

| Server | IP Address | Responsibility |
|---|---|---|
| Linux-Server-01 | 192.168.238.129 | Primary Linux and application server |
| Ubuntu Server | 192.168.238.128 | Secondary backend server |
| Linux-Server-02 | 192.168.238.130 | HAProxy load balancer |

*These are private lab network addresses.*

---

## 🛠️ Technology Stack

| Category | Technologies |
|---|---|
| Operating Systems | CentOS Stream 10, Ubuntu |
| Networking | TCP/IP, DNS, SSH, CCNA concepts |
| Web Servers | Nginx, Apache |
| Programming | Bash, Python |
| Application Framework | Flask |
| Application Server | Gunicorn |
| Templating | Jinja2 |
| Database | MariaDB |
| Load Balancing | HAProxy |
| Monitoring | Prometheus |
| Visualization | Grafana |
| Alerting | Alertmanager |
| Automation | Ansible, Bash |
| Version Control | Git, GitHub |
| Virtualization | VMware Workstation |
| Cloud Learning | AWS |

---

## 🔧 Major Infrastructure Implementations

### 1. Linux System Administration

- Installed and configured CentOS Stream 10.
- Managed Linux users, groups and permissions.
- Configured SSH access.
- Managed systemd services.
- Worked with partitions, filesystems and LVM.
- Implemented ACL and SELinux configurations.
- Configured firewalld.
- Performed Linux troubleshooting and log analysis.

### 2. Web Server Administration

- Installed and configured Nginx.
- Configured Apache HTTP Server.
- Worked with HTTP and HTTPS.
- Managed web server services.
- Configured application-facing web infrastructure.

### 3. Python Flask Application Deployment

Deployed an Employee Dashboard application using:

- Python Flask for application logic.
- Gunicorn as the WSGI application server.
- MariaDB for database integration.
- Jinja2 for dynamic HTML templating.
- systemd for application service management.

### 4. HAProxy – Load Balancing and High Availability

Implemented a multi-server backend architecture using HAProxy.

Practical implementations included:

- Frontend and backend configuration.
- Multiple backend server integration.
- HTTP health checks.
- Backend failure simulation.
- Automatic backend removal during failure.
- Backend recovery verification.
- Load-balancing configuration.

### 5. Monitoring and Observability

Implemented infrastructure monitoring using Prometheus and Grafana.

**Prometheus**
- Metrics collection and monitoring.
- Target discovery.
- Prometheus configuration.
- Health endpoint verification.

**Grafana**
- Monitoring dashboard setup.
- Prometheus data source integration.
- Dashboard access and verification.

**Alertmanager**
- Alertmanager installation and configuration.
- Alert processing and health checks.
- Service monitoring and verification.

### 6. Backup and Disaster Recovery

Practical work included:

- Linux backup procedures.
- Automated backup tasks.
- Rsync synchronization.
- Backup verification.
- Restore testing.
- Recovery troubleshooting.

### 7. Security and Firewall Management

- Firewalld zone configuration.
- Port-level firewall management.
- Restricting unnecessary public access.
- Verifying allowed services and ports.
- Securing monitoring endpoints.

---

## 📅 Learning and Implementation Timeline

| Day | Practical Focus |
|---|---|
| Day 01 | CentOS Stream 10 installation and server setup |
| Day 02 | Hostname, users, SSH and networking |
| Day 03 | Services, processes and logs |
| Day 04 | Storage, partitions and permissions |
| Day 05 | Bash scripting fundamentals |
| Day 06 | Git and GitHub |
| Day 07 | Linux practical assessment |
| Day 08–09 | Infrastructure backup, restore and synchronization |
| Day 10–12 | Application infrastructure, deployment and monitoring |
| Day 13 | HAProxy health checks, failover and recovery |
| Final Integration | Service verification, architecture documentation and project consolidation |
| Future Enhancement | Secure external access using Cloudflare Tunnel |

*The timeline summarizes the practical progression; individual day folders contain the detailed documentation.*

---

## 📂 Repository Structure

```text
CloudOps-BuildLab/
│
├── Day-01/
├── Day-02/
├── Day-03/
├── Day-04/
├── Day-05/
├── Day-06/
├── Day-07/
├── Day-08/
├── Day-09/
├── Day-10/
├── Day-11/
├── Day-12/
├── Day-13/
│
├── Screenshots/
│
├── CloudOps-BuildLab-Troubleshooting-Log.md
│
└── README.md
```

Each daily folder contains practical documentation, implementation details and selected screenshots demonstrating the work performed.

---

## 🎯 Engineering Objectives

The main objective of this project is to gain practical engineering experience in:

- Managing Linux-based infrastructure.
- Deploying and maintaining web applications.
- Building highly available application environments.
- Implementing monitoring and alerting.
- Automating repetitive administrative tasks.
- Troubleshooting real infrastructure failures.
- Understanding cloud and DevOps workflows.

---

## 👨‍💻 About Me

I am a Computer Engineering graduate working toward a career in Cloud and DevOps Engineering.

I have completed Cisco CCNA certification and am developing practical skills through Linux administration, infrastructure projects, AWS learning and DevOps technologies.

I believe in learning through implementation, troubleshooting and continuous improvement.

**My approach: Build it. Break it. Fix it. Understand it.**

---

## 📫 Connect With Me

- **LinkedIn:** [www.linkedin.com/in/taabish-khan-07a9a7211]
- **GitHub:** [https://github.com/TabzKhan]

---

⭐ If you find this project interesting, feel free to explore the repository and follow my engineering journey.

**CloudOps BuildLab — Learning by Building.**

## Final Architecture

The CloudOps-BuildLab project uses a multi-server architecture.

### Infrastructure
- Linux-Server-01: Nginx, Apache, Flask, Gunicorn, MariaDB and monitoring stack.
- Linux-Server-02: HAProxy load balancer.
- Ubuntu Backend: Secondary application backend.

### Application Flow
Users → HAProxy → Backend Servers

On Linux-Server-01:
Nginx → Apache → Gunicorn → Flask → MariaDB

### Monitoring
- Prometheus – Metrics collection
- Grafana – Monitoring dashboards
- Alertmanager – Alert management

### Architecture Diagram
![CloudOps-BuildLab Architecture](C:\Users\khant\Documents\GitHub\CloudOps-BuildLab\Architechture\CloudOps-BuildLab-Architecture-Page-1.drawio.png)