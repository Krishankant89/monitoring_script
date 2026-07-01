#!/bin/bash

echo "=================================="
echo "      SERVER PERFORMANCE STATS"
echo "=================================="
echo

# CPU Usage
echo "CPU Usage:"
cpu_usage=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')
printf "Total CPU Usage: %.2f%%\n" "$cpu_usage"
echo

# Memory Usage
echo "Memory Usage:"
free -m | awk 'NR==2 {
    used=$3;
    free=$4;
    total=$2;
    printf "Used: %d MB\nFree: %d MB\nUsage: %.2f%%\n", used, free, (used/total)*100
}'
echo

# Disk Usage
echo "Disk Usage (/):"
df -h / | awk 'NR==2 {
    printf "Used: %s\nFree: %s\nUsage: %s\n", $3, $4, $5
}'
echo

# Top 5 Processes by CPU Usage
echo "Top 5 Processes by CPU Usage:"
ps aux --sort=-%cpu | head -n 6
echo

# Top 5 Processes by Memory Usage
echo "Top 5 Processes by Memory Usage:"
ps aux --sort=-%mem | head -n 6
echo

# Stretch Goals

echo "OS Version:"
grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"'
echo

echo "System Uptime:"
uptime -p
echo

echo "Load Average:"
uptime | awk -F'load average:' '{print $2}'
echo

echo "Logged In Users:"
who | wc -l
echo

echo "Failed Login Attempts (if auth logs available):"
grep -c "Failed password" /var/log/auth.log 2>/dev/null || echo "Log file not accessible"
