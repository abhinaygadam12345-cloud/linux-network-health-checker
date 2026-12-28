
# Linux Network Health Checker

## Project Overview
A Bash-based Linux network diagnostic tool that checks network configuration, internet connectivity, and DNS resolution.

## Features
- IP address detection
- Network routing table inspection
- DNS configuration inspection
- Internet connectivity testing
- DNS resolution testing
- Automatic report generation
- Activity logging
- Required command availability checks

## Technologies Used
- Kali Linux
- Bash Scripting
- Linux Networking
- ping
- nslookup
- ip

## Project Structure
linux-network-health-checker/
├── network-check.sh
├── README.md
├── reports/
│   └── network-report.txt
└── logs/
    └── activity.log

## How to Run

```bash
chmod +x network-check.sh
./network-check.sh
```

## Output
The script generates:
- reports/network-report.txt
- logs/activity.log

## Learning Outcomes
- Linux networking fundamentals
- Bash automation
- Network diagnostics
- DNS troubleshooting
- Linux logging and reporting

## Disclaimer
This project is intended for educational and authorized diagnostic purposes.
