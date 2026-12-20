#!/bin/bash

APP_URL="http://127.0.0.1:8001/health"
LOG_FILE="/home/shri/linux-server-deployment/logs/monitor.log"

mkdir -p "$(dirname "$LOG_FILE")"

TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
DISK=$(df / | awk 'NR==2 {print $5}')
MEMORY=$(free | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}')
LOAD=$(awk '{print $1}' /proc/loadavg)

echo "[$TIMESTAMP] Disk: $DISK | Memory: ${MEMORY}% | CPU Load: $LOAD" >> "$LOG_FILE"

if curl -fsS "$APP_URL" > /dev/null; then
    echo "[$TIMESTAMP] HEALTH: OK" >> "$LOG_FILE"
else
    echo "[$TIMESTAMP] WARNING: Health check failed" >> "$LOG_FILE"
fi

if [ "${DISK%\%}" -ge 80 ]; then
    echo "[$TIMESTAMP] WARNING: Disk usage above 80%" >> "$LOG_FILE"
fi

if [ "$MEMORY" -ge 80 ]; then
    echo "[$TIMESTAMP] WARNING: Memory usage above 80%" >> "$LOG_FILE"
fi

echo "Monitoring completed."
