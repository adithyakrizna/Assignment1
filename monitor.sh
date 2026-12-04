#!/bin/bash

echo "=========================================="
echo "EC2 SYSTEM REPORT - $(date)"
echo "=========================================="

echo -e "\n--- RUNNING SERVICES ---"
systemctl list-units --type=service --state=running --no-pager | head -n 10

echo -e "\n--- CPU USAGE ---"
top -bn1 | grep "Cpu(s)" | awk '{print "CPU Load: " $2 + $4 "%"}'

echo -e "\n--- MEMORY USAGE ---"
free -h

echo -e "\n--- DISK USAGE ---"
df -h /
echo "=========================================="
