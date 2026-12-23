

# Day 13 — HAProxy Health Checks, Failover and Recovery

## Project Overview

Today's practical focused on improving the reliability and availability of the CloudOps-BuildLab infrastructure using HAProxy health checks.

We configured and tested backend health monitoring to ensure that traffic is directed only to healthy backend servers.

## Lab Architecture

| Component | IP Address | Role |
|---|---|---|
| Linux-Server-01 (CentOS Stream 10) | 192.168.238.129 | Backend Server 1 |
| Ubuntu Server | 192.168.238.128 | Backend Server 2 |
| Linux-Server-02 (CentOS Stream 10) | 192.168.238.130 | HAProxy Load Balancer |

## Practical Tasks Completed

### 1. Backend Health Checks

Configured HAProxy to monitor backend servers using HTTP health checks.

Configuration parameters included:

- `option httpchk GET /`
- `inter 3s` — health-check interval.
- `fall 3` — mark a backend DOWN after three consecutive failed checks.
- `rise 2` — mark a backend UP after two consecutive successful checks.

### 2. Backend Failure Simulation

Stopped the Nginx service on the Ubuntu backend to simulate a server failure.

Observed that:

- HAProxy detected the Ubuntu backend as DOWN.
- Requests continued to reach the healthy CentOS backend.
- The load balancer remained available.

### 3. Backend Recovery Testing

Restarted Nginx on the Ubuntu backend.

Observed that:

- HAProxy detected the backend recovery.
- Ubuntu was marked UP again.
- Both backend servers became available to receive traffic.

### 4. HAProxy Statistics Dashboard

Monitored backend status through the HAProxy Statistics Dashboard.

Dashboard URL:

`http://192.168.238.130:8404/stats`

The dashboard provided visibility into backend health, server status, sessions and traffic statistics.

## Key Concepts Learned

- Active health checks
- Backend UP and DOWN states
- Automatic failover
- Backend recovery
- High availability
- Load balancer monitoring
- HAProxy statistics dashboard

## Outcome

Successfully demonstrated backend health monitoring, failure detection, traffic failover and recovery using HAProxy.

The practical showed how a load balancer can maintain service availability when one backend becomes unavailable.

