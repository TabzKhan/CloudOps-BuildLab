# Day 12 – HAProxy Load Balancing and High Availability

## Objective
Deploy HAProxy as a load balancer to distribute HTTP requests between two backend web servers and demonstrate automatic failover.

## Lab Environment

| Component | IP Address | Role |
|---|---|---|
| Linux-Server-01 (CentOS) | 192.168.238.129 | Backend Server 1 |
| Ubuntu Server | 192.168.238.128 | Backend Server 2 |
| Linux-Server-02 | 192.168.238.130 | HAProxy Load Balancer |

## Technologies
- HAProxy 3.0.5
- Nginx
- CentOS Stream 10
- Ubuntu
- firewalld
- SELinux

## Practicals Completed

1. Installed and enabled HAProxy.
2. Configured HAProxy frontend and backend sections.
3. Configured round-robin load balancing.
4. Registered two backend web servers.
5. Validated HAProxy configuration.
6. Configured firewall access and SELinux connectivity.
7. Verified traffic distribution across both servers.
8. Simulated an Ubuntu backend failure.
9. Verified automatic failover to the healthy CentOS backend.
10. Restored Ubuntu and verified backend recovery.
11. Configured the HAProxy Statistics Dashboard on port 8404.

## Load Balancing Configuration

The HAProxy frontend listens on port 80 and forwards requests to the backend pool.

The backend uses the round-robin algorithm to distribute requests between CentOS and Ubuntu.

## High Availability Test

Ubuntu's Nginx service was temporarily stopped.

HAProxy detected the unhealthy backend and continued serving successful requests through CentOS.

After restarting Nginx, Ubuntu returned to the healthy backend pool.

## Statistics Dashboard

Dashboard URL: `http://192.168.238.130:8404/stats`

The dashboard provides backend health, connection and traffic statistics.

## Key Learnings

- Load balancing
- Round-robin algorithm
- Frontend and backend configuration
- HTTP health checks
- Automatic failover
- Backend recovery
- HAProxy monitoring

## Outcome

Successfully deployed a three-VM load-balancing environment with two backend servers, traffic distribution, health checks and failover testing.