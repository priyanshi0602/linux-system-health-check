#!/bin/bash

REPORT_FILE="system_health_report.txt"

echo "==============================" > $REPORT_FILE
echo " Linux System Health Report " >> $REPORT_FILE
echo " Generated on: $(date)" >> $REPORT_FILE
echo "==============================" >> $REPORT_FILE
echo "" >> $REPORT_FILE

echo "1. System Uptime" >> $REPORT_FILE
uptime >> $REPORT_FILE
echo "" >> $REPORT_FILE

echo "2. Disk Usage" >> $REPORT_FILE
df -h >> $REPORT_FILE
echo "" >> $REPORT_FILE

echo "3. Memory Usage" >> $REPORT_FILE
free -h >> $REPORT_FILE
echo "" >> $REPORT_FILE

echo "4. Top 5 CPU-consuming Processes" >> $REPORT_FILE
ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%cpu | head -n 6 >> $REPORT_FILE
echo "" >> $REPORT_FILE

echo "5. Top 5 Memory-consuming Processes" >> $REPORT_FILE
ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%mem | head -n 6 >> $REPORT_FILE
echo "" >> $REPORT_FILE

echo "6. Logged-in Users" >> $REPORT_FILE
who >> $REPORT_FILE
echo "" >> $REPORT_FILE

echo "7. Active Network Connections" >> $REPORT_FILE
ss -tuln >> $REPORT_FILE
echo "" >> $REPORT_FILE

echo "8. Recent Failed Login Attempts (if accessible)" >> $REPORT_FILE
if [ -f /var/log/auth.log ]; then
    grep "Failed password" /var/log/auth.log | tail -n 5 >> $REPORT_FILE
elif [ -f /var/log/secure ]; then
    grep "Failed password" /var/log/secure | tail -n 5 >> $REPORT_FILE
else
    echo "No auth log file accessible." >> $REPORT_FILE
fi
echo "" >> $REPORT_FILE

echo "Health check completed. Report saved to $REPORT_FILE"