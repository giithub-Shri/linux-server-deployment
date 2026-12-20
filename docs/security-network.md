# Security and Network Verification

## SSH
- SSH service active and running.
- SSH listens on port 22.
- GitHub SSH key authentication verified.

## Firewall
- UFW active.
- Default incoming policy: deny.
- Default outgoing policy: allow.
- SSH port 22 allowed.
- HTTP/HTTPS ports 80 and 443 allowed.

## Network
- DNS resolution for github.com successful.
- Ping test: 4 packets transmitted, 4 received.
- Packet loss: 0%.

## Application Ports
- Nginx project site: port 8081.
- Gunicorn: 127.0.0.1:8001.
- Gunicorn is restricted to localhost.

## Environment Note
This deployment was tested in a local Ubuntu/WSL environment.
It is not a public cloud deployment.
