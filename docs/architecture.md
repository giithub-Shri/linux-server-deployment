
# System Architecture

## Deployment Architecture

```mermaid
flowchart TD
    A[Client / Browser] -->|HTTP :8081| B[Nginx Reverse Proxy]
    B -->|127.0.0.1:8001| C[Gunicorn]
    C --> D[Flask Application]
    D --> E[JSON Response]

    F[systemd] -->|Manages process| C
    G[Bash Monitoring Script] -->|Health check| D
    G --> H[System Resource Logs]
    I[Cron Scheduler] -->|Runs periodically| G
    J[UFW Firewall] --> B
```

## HTTP Request Journey

1. The client requests the application using HTTP.
2. Nginx receives the request on port 8081.
3. Nginx forwards it to Gunicorn at 127.0.0.1:8001.
4. Gunicorn passes the request to Flask.
5. Flask processes the request and generates a JSON response.
6. The response travels back through Gunicorn and Nginx to the client.

## Service Management

- systemd manages the Gunicorn application process.
- Nginx acts as the reverse proxy.
- Cron schedules periodic monitoring.
- Bash scripts record resource usage and application health.
# System Architecture

1. Client sends an HTTP request to Nginx.
2. Nginx listens on port 8081.
3. Nginx forwards requests to Gunicorn on 127.0.0.1:8001.
4. Gunicorn runs the Flask application.
5. Flask returns JSON responses.
6. The monitoring script checks application health and system resources.
7. systemd manages the application service.
