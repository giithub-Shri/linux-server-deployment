#!/bin/bash

echo "Checking application service..."

if systemctl is-active --quiet linux-server-deployment; then
    echo "Service: RUNNING"
else
    echo "Service: FAILED"
    exit 1
fi

if curl -fsS http://127.0.0.1:8081/health; then
    echo
    echo "Health check: PASSED"
else
    echo "Health check: FAILED"
    exit 1
fi
