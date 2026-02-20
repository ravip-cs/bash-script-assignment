#!/bin/bash

# q5_user_report.sh
# User account report with security checks

echo "========== USER REPORT =========="

echo "Total Users: $(wc -l < /etc/passwd)"

echo "Users with UID 0 (Root privileges):"
awk -F: '$3==0 {print $1}' /etc/passwd

echo "Users with Login Shell:"
awk -F: '$7 !~ /nologin|false/ {print $1}' /etc/passwd

echo "Users Currently Logged In:"
who

echo "Last Login Details:"
last -a | head -5

echo "Users without password (if any):"
sudo awk -F: '($2==""){print $1}' /etc/shadow 2>/dev/null

echo "================================="
