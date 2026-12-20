# System Architecture

1. Client sends an HTTP request to Nginx.
2. Nginx listens on port 8081.
3. Nginx forwards requests to Gunicorn on 127.0.0.1:8001.
4. Gunicorn runs the Flask application.
5. Flask returns JSON responses.
6. The monitoring script checks application health and system resources.
7. systemd manages the application service.
