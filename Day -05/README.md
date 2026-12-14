# Day 5 — Grafana Linux Server Monitoring Dashboard

## Objective

Install and configure Grafana, connect it to Prometheus, and build a dashboard to monitor Linux server performance.

## Environment

- Operating System: CentOS Stream 10
- Server: Linux-Server-01
- Monitoring system: Prometheus 3.16.0
- Metrics exporter: Node Exporter 1.13.1
- Visualization tool: Grafana 13.4.0
- Prometheus URL: `http://localhost:9091`
- Node Exporter endpoint: `http://localhost:9100/metrics`
- Grafana port: `3000`

## Tasks Completed

1. Installed Grafana on the Linux server.
2. Started and enabled the Grafana systemd service.
3. Verified that Grafana was listening on port `3000`.
4. Opened Grafana from the Windows host using the Linux VM's IP address.
5. Logged in to the Grafana web interface.
6. Added Prometheus as a Grafana data source.
7. Tested the data source connection successfully.
8. Created the dashboard `Linux Server Monitoring Dashboard`.
9. Added monitoring panels for CPU, memory, disk, network download, network upload, and system load.
10. Configured automatic dashboard refresh to 15 seconds.
11. Set the dashboard time range to the last 5 minutes.

## Dashboard Panels

| Panel | Metric / PromQL |
|---|---|
| CPU Usage | `100 * (1 - avg by (instance) (rate(node_cpu_seconds_total{mode="idle"}[5m])))` |
| Memory Usage | `100 * (1 - (node_memory_MemAvailable_bytes / node_memory_MemTotal_bytes))` |
| Disk Usage | `100 * (1 - (node_filesystem_avail_bytes{mountpoint="/",fstype!="rootfs"} / node_filesystem_size_bytes{mountpoint="/",fstype!="rootfs"}))` |
| Network Download | `rate(node_network_receive_bytes_total{device="ens33"}[5m])` |
| Network Upload | `rate(node_network_transmit_bytes_total{device="ens33"}[5m])` |
| System Load | `node_load1` |

## Dashboard Configuration

- Dashboard name: `Linux Server Monitoring Dashboard`
- Refresh interval: 15 seconds
- Time range: Last 5 minutes
- Data source: Prometheus

## Learning Outcomes

- Understood the role of Grafana in monitoring and visualization.
- Connected Grafana to a Prometheus data source.
- Used PromQL queries to visualize server metrics.
- Created gauge and time-series panels.
- Learned the difference between dashboard refresh interval and dashboard time range.

## Verification

The dashboard displayed data from the Linux server for all six monitoring panels.

**Note:** Metric values are live readings and will change over time.

## Screenshots

See the `Screenshots/` folder for evidence of the Grafana installation, data source configuration, and completed monitoring dashboard.

## Next Steps

Continue with monitoring improvements, alerting, and failure simulation in the next project sessions.