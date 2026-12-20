#!/bin/bash
echo "Hostname: $(hostname)"
echo "Uptime: $(uptime -p)"
echo "Disk:"
df -h /
echo "Memory:"
free -h
echo "CPU Load:"
uptime
