# Linux System Health Check Automation Script

A beginner-friendly Linux automation project that generates a system health report using a Bash script.

## Features
- Checks system uptime
- Displays disk usage
- Displays memory usage
- Lists top CPU-consuming processes
- Lists top memory-consuming processes
- Shows logged-in users
- Displays active network connections
- Attempts to capture recent failed login attempts

## Tech Stack
- Bash / Shell Scripting
- Linux commands
- System monitoring tools

## Run the Script
```bash
chmod +x health_check.sh
./health_check.sh
```

## Output
The script generates a file:

```bash
system_health_report.txt
```

This file contains a full health summary of the Linux system.

## Commands Used
- `uptime`
- `df -h`
- `free -h`
- `ps`
- `who`
- `ss -tuln`
- `grep`