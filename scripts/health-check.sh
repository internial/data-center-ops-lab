#!/bin/bash
# health-check.sh — Basic server health report (RHEL)
# Usage: ./health-check.sh

echo "===== SERVER HEALTH REPORT ====="
echo "Date: $(date)"
echo "Hostname: $(hostname)"
echo

echo "===== CPU ====="
uptime
echo
lscpu | grep -E "Model name|CPU\(s\)|Thread"

echo
echo "===== MEMORY ====="
free -h

echo
echo "===== DISK ====="
df -h
echo
lsblk

echo
echo "===== FAILED SERVICES ====="
systemctl --failed

echo
echo "===== RECENT SYSTEM ERRORS (last 10) ====="
journalctl -p err -b -n 10 --no-pager

echo
echo "===== TOP PROCESSES (by CPU) ====="
ps aux --sort=-%cpu | head -6

echo
echo "===== DONE ====="