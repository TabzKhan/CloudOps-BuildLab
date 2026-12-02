# Day 04 – Linux Server Monitoring with Prometheus and Node Exporter

## 1. Project Overview

On Day 4 of CloudOps BuildLab, I implemented a basic Linux server monitoring setup using **Prometheus** and **Node Exporter** on CentOS Stream 10.

The objective was to monitor server health and collect system-level metrics such as CPU usage, memory availability, disk usage, and system load.

## 2. Lab Environment

| Component | Configuration |
|---|---|
| Operating System | CentOS Stream 10 |
| Server Hostname | linux-server-01 |
| Server IP | 192.168.38.128 |
| CPU | 2 vCPUs |
| RAM | 3 GB configured |
| Virtualization | VMware Workstation |
| Network | NAT |
| Prometheus Version | 3.16.0 |
| Node Exporter Version | 1.13.1 |

## 3. Monitoring Architecture

The monitoring workflow:

1. Node Exporter collects system-level metrics from Linux.
2. Node Exporter exposes these metrics on port 9100.
3. Prometheus connects to Node Exporter and collects metrics.
4. Prometheus stores the collected time-series data.
5. PromQL queries help analyze the collected metrics.

**Architecture:**

Linux Server → Node Exporter (9100) → Prometheus (9091) → PromQL

## 4. Node Exporter Installation

Created a dedicated system user:

```bash
sudo useradd --system --no-create-home --shell /sbin/nologin node_exporter
```

Downloaded and extracted Node Exporter 1.13.1.

Copied the executable to:

```text
/usr/local/bin/node_exporter
```

Created a systemd service:

```text
/etc/systemd/system/node_exporter.service
```

Enabled and started the service:

```bash
sudo systemctl daemon-reload
sudo systemctl enable node_exporter
sudo systemctl start node_exporter.service
```

Verified its status:

```bash
systemctl status node_exporter
```

**Result:** Node Exporter was successfully running as a systemd-managed service.

## 5. Node Exporter Verification

Checked the metrics endpoint:

```bash
curl http://localhost:9100/metrics
```

Verified the HTTP response:

```bash
curl -s -D - -o /dev/null http://localhost:9100/metrics
```

Received:

```text
HTTP/1.1 200 OK
```

This confirmed that Node Exporter was responding successfully.

## 6. Prometheus Installation

Created a dedicated Prometheus system user:

```bash
sudo useradd --system --no-create-home --shell /sbin/nologin prometheus
```

Created the required directories:

```bash
sudo mkdir -p /etc/prometheus /var/lib/prometheus
```

Assigned ownership:

```bash
sudo chown prometheus:prometheus /etc/prometheus /var/lib/prometheus
```

Downloaded and extracted Prometheus 3.16.0.

Copied the Prometheus and Promtool binaries into:

```text
/usr/local/bin/
```

Verified the versions:

```bash
prometheus --version
promtool --version
```

## 7. Prometheus Configuration

Configured Prometheus to scrape itself and Node Exporter.

Configuration file:

```text
prometheus.yml
```

Important configuration settings:

```yaml
global:
  scrape_interval: 15s
  evaluation_interval: 15s

scrape_configs:
  - job_name: 'prometheus'
    static_configs:
      - targets: ['localhost:9091']
    labels:
      app: 'prometheus'
    scrape_native_histograms: true

  - job_name: 'node_exporter'
    fallback_scrape_protocol: PrometheusText0.0.4
    static_configs:
      - targets: ['localhost:9100']
```

### Configuration explanation

- `scrape_interval: 15s` – Collect metrics every 15 seconds.
- `evaluation_interval: 15s` – Evaluate configured recording and alerting rules every 15 seconds.
- `localhost:9091` – Prometheus monitoring endpoint.
- `localhost:9100` – Node Exporter metrics endpoint.
- `job_name` – Identifies each monitoring job.
- `fallback_scrape_protocol` – Provides a fallback protocol when the scrape response does not have a recognized protocol content type.

Validated the configuration:

```bash
./promtool check config prometheus.yml
```

**Result:** SUCCESS.

## 8. Prometheus Startup

Port 9090 was already occupied by the Cockpit service.

Instead of stopping Cockpit, Prometheus was configured to use port 9091.

Started Prometheus manually:

```bash
./prometheus --config.file=prometheus.yml --web.listen-address=:9091
```

Opened the firewall port:

```bash
sudo firewall-cmd --add-port=9091/tcp --permanent
sudo firewall-cmd --reload
```

Prometheus web interface:

```text
http://192.168.38.128:9091
```

**Note:** Prometheus was running in the foreground during this lab session. Its systemd service configuration is still pending.

## 9. Monitoring Targets

Verified the targets through the Prometheus Targets page.

| Target | Endpoint | Status |
|---|---|---|
| Prometheus | localhost:9091 | UP |
| Node Exporter | localhost:9100 | UP |

Both targets were successfully scraped.

## 10. PromQL Queries Practiced

### Check target availability

```promql
up
```

1 = UP  
0 = DOWN

### System load average

```promql
node_load1
```

Displays the one-minute system load average.

### Available memory

```promql
node_memory_MemAvailable_bytes
```

Displays available memory in bytes.

### Memory usage percentage

```promql
100 * (1 - (node_memory_MemAvailable_bytes / node_memory_MemTotal_bytes))
```

Observed approximately 62.43% memory usage during testing.

### CPU usage percentage

```promql
100 * (1 - avg by (instance) (rate(node_cpu_seconds_total{mode="idle"}[5m])))
```

Observed approximately 1.64% CPU usage during testing.

### Root filesystem usage percentage

```promql
100 * (1 - (node_filesystem_avail_bytes{mountpoint="/",fstype!="rootfs"} / node_filesystem_size_bytes{mountpoint="/",fstype!="rootfs"}))
```

Observed approximately 21.10% root filesystem usage during testing.

*These readings are snapshots from the lab session, not permanent server performance values.*

## 11. Troubleshooting Performed

### Issue 1: Prometheus port conflict

**Problem:** Port 9090 was already occupied by Cockpit.

**Investigation:** Checked listening ports and systemd sockets.

**Solution:** Configured Prometheus to listen on port 9091 instead.

### Issue 2: Prometheus target showing DOWN

**Problem:** The Prometheus self-scrape target was initially configured to use port 9090.

**Solution:** Updated the target to `localhost:9091`, validated the configuration, and restarted Prometheus.

### Issue 3: Firewall access

**Problem:** Prometheus required access through the server firewall.

**Solution:** Permanently allowed TCP port 9091 and reloaded firewalld.

## 12. Day 4 Learning Outcomes

By completing this practical, I learned:

- How server monitoring works.
- How to install and configure Node Exporter.
- How to install Prometheus.
- How Prometheus collects metrics through scraping.
- How to configure monitoring targets.
- How to validate Prometheus configuration using Promtool.
- How to use PromQL for CPU, RAM, disk, and system load monitoring.
- How to troubleshoot service and port-related issues.
- How to configure firewalld for monitoring access.

## 13. Next Steps

- Configure Prometheus as a systemd service.
- Install Grafana.
- Connect Grafana to Prometheus.
- Build a Linux server monitoring dashboard.
- Configure monitoring alerts.

---

**Project:** CloudOps-BuildLab  
**Day:** 04  
**Status:** Prometheus and Node Exporter monitoring successfully tested.  
**Next:** Day 05 – Grafana Monitoring Dashboard.