# Troubleshooting: Nginx 502 Bad Gateway

## Issue
Nginx returned HTTP 502 after restarting the application service.

## Diagnosis
- Checked systemd service status.
- Checked Gunicorn logs and listening port.
- Tested Gunicorn directly using curl.
- Inspected Nginx error logs.
- Confirmed Nginx upstream was 127.0.0.1:8001.

## Root cause
Nginx attempted to connect while the application service was restarting, resulting in a temporary connection refusal.

## Resolution
Waited for Gunicorn to start and verified both direct and proxied health endpoints returned HTTP 200.

## Verification
curl http://127.0.0.1:8001/health
curl http://127.0.0.1:8081/health
