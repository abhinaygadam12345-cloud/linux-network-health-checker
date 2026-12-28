#!/bin/bash

# Linux Network Health Checker
# Project: Network Diagnostics

set -o pipefail

REPORT="reports/network-report.txt"
LOG="logs/activity.log"

# Create required directories
mkdir -p reports logs

# Check required commands
for cmd in ip ping nslookup tee
do
    if ! command -v "$cmd" > /dev/null 2>&1
    then
        echo "ERROR: Required command $cmd is not installed"
        exit 1
    fi
done

# Log project start
echo "$(date) - Network health check started" >> "$LOG"

# Save output to report and display on terminal
exec > >(tee "$REPORT") 2>&1

echo "========================================"
echo "       LINUX NETWORK HEALTH CHECK"
echo "========================================"

echo ""
echo "Date and Time:"
date

echo ""
echo "===== IP ADDRESS ====="
ip addr

echo ""
echo "===== ROUTING TABLE ====="
ip route

echo ""
echo "===== DNS CONFIGURATION ====="
cat /etc/resolv.conf

echo ""
echo "===== INTERNET CONNECTIVITY ====="

if ping -c 4 8.8.8.8 > /dev/null 2>&1
then
    echo "Internet connectivity: AVAILABLE"
else
    echo "Internet connectivity: NOT AVAILABLE"
fi

echo ""
echo "===== DNS CONNECTIVITY TEST ====="

if nslookup google.com > /dev/null 2>&1
then
    echo "DNS resolution: WORKING"
else
    echo "DNS resolution: FAILED"
fi

# Log completion
echo "$(date) - Network health check completed" >> "$LOG"

echo ""
echo "========================================"
echo "       NETWORK CHECK COMPLETED"
echo "========================================"
echo "Report saved at: $REPORT"
echo "Activity log: $LOG"

