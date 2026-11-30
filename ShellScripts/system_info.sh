#!/bin/bash
# system_info.sh - Shows system information
echo "=== System Information ==="
echo "Hostname: $(hostname)"
echo "User: $(whoami)"
echo "Date: $(date)"
echo "OS: $(uname -s) $(uname -r)"
echo "CPU: $(lscpu | grep 'Model name' | cut -d: -f2)"
echo "Memory:"
free -h
echo "Disk Usage:"
df -h | head -5
echo "Uptime: $(uptime -p)"
