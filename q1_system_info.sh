#!/bin/bash

# q1_system_info.sh
# Displays basic system information

echo "========== SYSTEM INFORMATION =========="

echo "Hostname: $(hostname)"
echo "Current User: $(whoami)"
echo "Operating System:"
lsb_release -d 2>/dev/null | cut -f2

echo "Kernel Version: $(uname -r)"

echo "Uptime:"
uptime -p

echo "IP Address:"
hostname -I

echo "Memory Usage:"
free -h

echo "Disk Usage:"
df -h /

echo "========================================"
