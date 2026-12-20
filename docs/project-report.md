# Linux Server Deployment, Security and Monitoring

**Project Report**

**Project:** Linux Server Deployment  
**Environment:** Ubuntu Linux on WSL  
**Application:** Python Flask Web Application  
**Version:** 1.0  
**Date:** 20 December 2026

---

## 1. Introduction

The objective of this project was to deploy, configure, secure and monitor a Python-based web application in a Linux environment using standard DevOps tools and practices.

The project demonstrates the deployment lifecycle of a web application, including Linux environment preparation, application server configuration, reverse proxy setup, process management, monitoring, automation and version control.

A Flask application was deployed using Gunicorn as its application server and Nginx as a reverse proxy. The systemd service manager was configured to manage the application process, while Bash scripts and cron were used for monitoring and automation.

The project was developed and tested in a local Ubuntu environment running through Windows Subsystem for Linux (WSL). It demonstrates Linux server administration concepts but is not a deployment on a public cloud server.

### Project Objectives

1. Configure a Linux server environment.
2. Deploy a Python Flask application.
3. Configure Nginx as a reverse proxy.
4. Manage application processes using systemd.
5. Implement application health checks and system monitoring.
6. Automate installation and setup tasks using Bash.
7. Implement networking and firewall configurations.
8. Maintain the project using Git and GitHub.

## 2. Technology Stack

| Technology | Purpose |
|---|---|
| Ubuntu Linux | Operating environment |
| Python | Application programming language |
| Flask | Web application framework |
| Gunicorn | WSGI application server |
| Nginx | Reverse proxy |
| systemd | Application process management |
| Bash | Automation and monitoring |
| UFW | Firewall management |
| Git | Version control |
| GitHub | Remote repository and collaboration |

## 3. Server Setup and Application Deployment

### 3.1 Linux Environment Preparation

The project was developed in an Ubuntu Linux environment using WSL.

A dedicated project directory was created to organize the application, configuration files, scripts, documentation and monitoring logs.

The required packages and Python dependencies were installed, including Flask and Gunicorn. A Python virtual environment was used to isolate the application's dependencies.

### 3.2 Flask Application

A Flask application was developed with three primary endpoints:

| Endpoint | Function |
|---|---|
| `/` | Returns application status |
| `/health` | Returns application health |
| `/info` | Returns application information |

The `/health` endpoint returns a JSON response indicating whether the application is operational.

Example response:

```json
{
  "status": "healthy"
}
```

### 3.3 Gunicorn Configuration

Gunicorn was configured to serve the Flask application using three worker processes.

The application listens on:

`127.0.0.1:8001`

Binding Gunicorn to the localhost interface prevents it from directly accepting connections from external network interfaces.

### 3.4 systemd Process Management

A systemd service named `linux-server-deployment` was created to manage the application.

A dedicated system account named `linuxapp` was configured to run the service.

The service configuration includes:

- Application working directory.
- Service user and group.
- Python virtual environment path.
- Gunicorn startup command.
- Automatic restart configuration.
- Startup dependency configuration.

The service was enabled and verified as active using:

```bash
sudo systemctl status linux-server-deployment
```

The final verification returned:

`active`

## 4. Nginx Reverse Proxy Configuration

Nginx was configured as a reverse proxy in front of Gunicorn.

The project uses the following configuration:

| Component | Port |
|---|---:|
| Nginx | 8081 |
| Gunicorn | 8001 |

The request flow is:

1. A client sends an HTTP request to Nginx.
2. Nginx receives the request on port 8081.
3. Nginx forwards the request to Gunicorn at `127.0.0.1:8001`.
4. Gunicorn forwards the request to the Flask application.
5. Flask processes the request and generates a response.
6. The response returns through Gunicorn and Nginx to the client.

Nginx also forwards request headers containing host and client address information.

### Architecture Diagram

```text
             CLIENT
                |
                | HTTP Request
                v
       NGINX REVERSE PROXY
           Port 8081
                |
                | Proxy Request
                v
          GUNICORN SERVER
          127.0.0.1:8001
                |
                v
         FLASK APPLICATION
                |
                v
          JSON RESPONSE

       SYSTEMD manages Gunicorn

       CRON schedules monitoring

       BASH scripts collect metrics
```

## 5. Networking and Security

### 5.1 SSH

The SSH service was checked and confirmed to be active.

The service was listening on port 22. GitHub SSH key authentication was also tested successfully.

The GitHub authentication test returned a successful authentication message.

This confirms GitHub access through SSH; it does not independently establish that password authentication for the local SSH server has been disabled.

### 5.2 Firewall Configuration

UFW was enabled with the following policies:

- Incoming traffic: denied by default.
- Outgoing traffic: allowed by default.
- SSH port 22: allowed.
- HTTP port 80: allowed.
- HTTPS port 443: allowed.

The project uses Nginx on port 8081. This port was not explicitly added to the UFW allow rules, and the application was tested locally in the WSL environment.

### 5.3 Network Verification

The following commands were used:

```bash
sudo systemctl status ssh
sudo ufw status verbose
sudo ss -tulpn
dig github.com
ping -c 4 github.com
```

DNS resolution for GitHub completed successfully. The ping test received all four packets, with zero packet loss.

The listening-port inspection confirmed that Gunicorn was bound to localhost and Nginx was listening on the configured project port.

## 6. Monitoring and Automation

### 6.1 Monitoring Script

A Bash monitoring script was developed to collect system and application information.

It monitors:

- Disk utilization.
- Memory utilization.
- CPU load average.
- Application health endpoint.

The script records timestamped information in:

`logs/monitor.log`

Warnings are generated when disk or memory utilization reaches the configured 80% threshold.

### 6.2 Cron Scheduling

Cron was configured to execute the monitoring script once every minute.

This enables periodic monitoring without requiring manual execution.

### 6.3 Deployment Verification

A separate script, `verify_deployment.sh`, was developed to check whether the application service is active and whether the health endpoint responds successfully.

The verification script returned:

```text
Checking application service...
Service: RUNNING
{"status":"healthy"}

Health check: PASSED
```

### 6.4 Setup Automation

The `setup.sh` script automates package installation, Python virtual environment creation, dependency installation, script permissions and systemd daemon reload.

The application service and Nginx configuration were provisioned separately during the project setup. Therefore, the script is a setup aid rather than a complete one-command fresh-server deployment.

## 7. Troubleshooting and Testing

During deployment, Nginx returned a temporary `502 Bad Gateway` response after the application service was restarted.

The issue was investigated by:

1. Checking the systemd service status.
2. Inspecting Gunicorn logs.
3. Checking the application listening port.
4. Testing Gunicorn directly using curl.
5. Inspecting Nginx error logs.

The investigation identified a temporary connection refusal while Gunicorn was restarting.

After the application service became available, both the direct application health check and the Nginx-proxied health check returned successful responses.

This incident and its resolution were documented in `docs/troubleshooting.md`.

### Final Test Results

| Test | Result |
|---|---|
| systemd service status | Active |
| Nginx health endpoint | HTTP 200 OK |
| Application health response | Healthy |
| Deployment verification script | Passed |
| Monitoring health checks | OK |
| Disk utilization at final check | 1% |
| Memory utilization at final check | 10% |
| Git working tree | Clean |

The monitoring values represent the recorded environment at the time of testing and are not permanent system performance measurements.

## 8. Git and GitHub Workflow

Git was used for source-code management and version control.

The project was maintained in a GitHub repository:

https://github.com/giithub-Shri/linux-server-deployment

The Git workflow included:

- Initial project commit.
- Separate feature branches.
- Feature development and merging.
- Two GitHub pull requests.
- Merge conflict creation and resolution.
- Documentation updates.
- Release tagging.

Two pull requests were successfully merged into the main branch.

A deliberate merge conflict was also created between two feature branches and resolved before the changes were integrated.

The project was tagged as version `v1.0`.

## 9. Conclusion

This project provided practical experience with Linux administration and DevOps deployment workflows.

A Flask web application was successfully deployed using Gunicorn and Nginx, with systemd managing the application process. Monitoring scripts and cron scheduling were implemented to track system resource usage and application health.

Firewall configuration, SSH verification, network testing and troubleshooting were also performed.

Git and GitHub were used to maintain the project, manage feature branches, merge pull requests and document development history.

The project demonstrates the core workflow of deploying and maintaining a Linux-hosted web application. Further improvements could include deployment to a remote cloud server, HTTPS certificate configuration, centralized logging, more comprehensive monitoring and complete fresh-server provisioning automation.
