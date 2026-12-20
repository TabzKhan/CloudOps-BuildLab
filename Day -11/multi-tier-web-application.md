# Day 11 – Multi-Tier Web Application Deployment

## CloudOps BuildLab

### Project Overview

On Day 11 of CloudOps BuildLab, I deployed a multi-tier web application on CentOS Stream 10 using Nginx, Apache HTTP Server, Gunicorn, Flask and MariaDB.

The objective was to understand how different application components communicate, how reverse proxies work, how applications connect to databases, and how systemd manages application services.

### Architecture

```text
                 Windows Browser
                        |
                     HTTP :80
                        |
                     NGINX
                        |
                 Reverse Proxy
                        |
                  APACHE :8080
                        |
                 Reverse Proxy
                        |
               GUNICORN :5000
                        |
                  FLASK APP
                        |
                  PyMySQL
                        |
                 MARIADB :3306
```

### Technologies Used

| Technology | Purpose |
|---|---|
| CentOS Stream 10 | Operating system |
| Nginx | Frontend web server and reverse proxy |
| Apache HTTP Server | Backend web server and reverse proxy |
| Python 3.12 | Application programming language |
| Flask | Python web framework |
| Gunicorn | Production WSGI application server |
| MariaDB | Relational database |
| PyMySQL | Python-to-MariaDB connectivity |
| systemd | Application service management |
| SELinux | Mandatory access control |
| firewalld | Firewall management |

### Implementation

#### 1. Nginx Installation and Configuration
- Installed Nginx.
- Enabled and started the Nginx service.
- Opened HTTP access through firewalld.
- Created a custom CloudOps BuildLab web page.
- Configured Nginx to forward requests to Apache on port 8080.

#### 2. Apache HTTP Server
- Installed Apache HTTP Server (`httpd`).
- Changed its listening port from 80 to 8080.
- Configured the Apache document root.
- Created a custom Apache web page.
- Configured Apache reverse proxying to Gunicorn on port 5000.

#### 3. MariaDB Database
- Installed and enabled MariaDB.
- Created the `cloudops_db` database.
- Created an `employees` table.
- Inserted three employee records.
- Practised SELECT, WHERE, ORDER BY, UPDATE and DELETE.
- Created a dedicated application database account with limited database privileges.

#### 4. Flask Application
- Created a Python project directory.
- Created an isolated Python virtual environment.
- Installed Flask and PyMySQL.
- Developed an employee dashboard using Flask.
- Connected Flask to MariaDB.
- Retrieved employee records and displayed them in an HTML table.

#### 5. Gunicorn Deployment
- Installed Gunicorn inside the Python virtual environment.
- Started the Flask application using two Gunicorn workers.
- Bound Gunicorn to `127.0.0.1:5000`.
- Created a systemd service named `cloudops-flask.service`.
- Enabled automatic service startup at boot.

#### 6. SELinux Troubleshooting
Gunicorn initially failed to execute through systemd because SELinux prevented execution of files in the virtual environment's `venv/bin` directory.

The issue was resolved by applying a persistent SELinux file-context rule and restoring the appropriate labels.

```bash
sudo semanage fcontext -a -t bin_t '/home/cloudadmin/cloudops-python-app/venv/bin(/.*)?'
sudo restorecon -Rv /home/cloudadmin/cloudops-python-app/venv/bin
sudo systemctl restart cloudops-flask
```

SELinux remained enforcing.

#### 7. Automatic Recovery Testing
- Simulated an application process failure using SIGKILL.
- Verified that systemd detected the failure.
- Confirmed that Gunicorn restarted automatically.
- Verified application availability using curl.

#### 8. Logging and Troubleshooting
Inspected logs using:

```bash
sudo journalctl -u cloudops-flask -n 30 --no-pager
sudo tail -n 20 /var/log/httpd/cloudops-flask-access.log
sudo tail -n 20 /var/log/httpd/cloudops-flask-error.log
sudo tail -n 20 /var/log/nginx/access.log
sudo tail -n 20 /var/log/nginx/error.log
```

#### 9. Reboot Verification
After rebooting the server, verified that all four services were active and enabled:

- Nginx
- Apache HTTP Server
- MariaDB
- CloudOps Flask/Gunicorn

Tested the application endpoints:

```bash
curl -I http://127.0.0.1:5000
curl -I http://127.0.0.1:8080
curl -I http://127.0.0.1
```

All three returned HTTP 200 OK.

### Final Result

Successfully deployed and verified a multi-tier employee dashboard with:

- Nginx and Apache reverse proxy integration.
- Flask application served through Gunicorn.
- MariaDB database connectivity.
- systemd application management.
- SELinux troubleshooting.
- Automatic service recovery.
- Application and web-server log inspection.
- Successful reboot and HTTP verification.

### Important Security Notes

- Gunicorn listens on localhost rather than exposing port 5000 publicly.
- MariaDB is intended to remain accessible locally.
- Database credentials must not be committed to a public repository.
- Use environment variables or a protected configuration file for application secrets.
- Keep SELinux enforcing.

### Project Environment

- Operating System: CentOS Stream 10
- Server IP used in the lab: `192.168.238.129`
- Nginx: `80`
- Apache: `8080`
- Gunicorn: `5000`
- MariaDB: `3306`

This project was completed as a hands-on CloudOps BuildLab learning exercise in a VMware virtual machine environment.