# Linux Server Deployment

A Linux server deployment project demonstrating application hosting, process management, reverse proxy configuration, monitoring, automation, and Git-based collaboration.

## Project Overview

This project deploys a Flask web application on an Ubuntu Linux environment using Gunicorn as the application server and Nginx as a reverse proxy.

The application is managed by systemd and includes automated health checks and system resource monitoring.

**Environment:** Local Ubuntu/WSL environment  
**Release:** v1.0

## Technology Stack

- Ubuntu Linux
- Python
- Flask
- Gunicorn
- Nginx
- systemd
- Bash
- UFW
- Git and GitHub

## Architecture

```text
             Client
               |
               v
        Nginx (Port 8081)
               |
               v
     Gunicorn (127.0.0.1:8001)
               |
               v
          Flask App
               |
               v
        JSON Responses

     systemd manages Gunicorn
     Bash scripts monitor system
```

## Features

- Flask application with `/`, `/health`, and `/info` endpoints.
- Gunicorn application server with multiple workers.
- Nginx reverse proxy.
- systemd service management.
- Dedicated `linuxapp` service account.
- UFW firewall configuration.
- Automated disk, memory, CPU-load, and application health monitoring.
- Cron-based monitoring automation.
- Deployment verification script.
- Automated setup script.
- Troubleshooting documentation.
- Git feature branches, pull requests, and merge conflict resolution.

## Project Structure

```text
linux-server-deployment/
├── app/
│   ├── __init__.py
│   └── routes.py
├── config/
├── docs/
│   ├── architecture.md
│   ├── deployment.txt
│   ├── security-network.md
│   └── troubleshooting.md
├── logs/
├── scripts/
│   ├── setup.sh
│   ├── monitor.sh
│   ├── system_info.sh
│   └── verify_deployment.sh
├── requirements.txt
├── run.py
├── README.md
└── .gitignore
```

## Application Endpoints

| Endpoint | Purpose |
|---|---|
| `/` | Application status |
| `/health` | Health check |
| `/info` | Application information |

## Deployment Details

| Component | Configuration |
|---|---|
| Application | Flask |
| Application server | Gunicorn |
| Gunicorn address | 127.0.0.1:8001 |
| Reverse proxy | Nginx |
| Nginx port | 8081 |
| Process manager | systemd |
| Service user | linuxapp |

## Monitoring and Automation

The monitoring script records:

- Disk utilization
- Memory utilization
- CPU load average
- Application health status
- Timestamped warnings

Cron executes the monitoring script automatically.

## Security and Networking

- UFW firewall enabled.
- Default incoming traffic policy set to deny.
- SSH access permitted on port 22.
- HTTP/HTTPS firewall rules configured.
- Gunicorn bound to localhost.
- Dedicated application service account.
- GitHub SSH key authentication verified.

## Git Workflow

The project uses:

- Feature branches
- Pull requests
- Merged feature development
- Documented merge conflict resolution
- Version tagging

Release tag: `v1.0`

## Verification

Run the deployment verification script:

```bash
./scripts/verify_deployment.sh
```

Check application health:

```bash
curl http://127.0.0.1:8081/health
```

View application service status:

```bash
sudo systemctl status linux-server-deployment
```

## Limitations

This project was developed and tested in a local Ubuntu/WSL environment. It is not a public cloud deployment.

## Author

GitHub: https://github.com/giithub-Shri
# Linux Server Deployment and Monitoring

## Overview

A DevOps project focused on deploying, securing, and monitoring
a Python web application on an Ubuntu Linux server.

## Technology Stack

- Ubuntu Linux
- Python
- Flask
- Gunicorn
- Nginx
- systemd
- Bash
- Git and GitHub

## Project Objectives

1. Configure a Linux server environment.
2. Deploy a Flask application.
3. Configure Nginx as a reverse proxy.
4. Manage application processes using systemd.
5. Implement monitoring and health checks.
6. Automate server configuration.
7. Document networking, security and troubleshooting.

## Status

Project initialization.
