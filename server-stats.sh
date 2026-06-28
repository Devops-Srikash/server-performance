#!/bin/bash

echo "server performance stats:"

echo ""
echo "Total CPU usage"
echo "-----------------------------------------------------"
CPU_IDLE=$(top -bn1 | grep "Cpu(s)" | awk '{print $8}')
CPU_USED=$(echo "100 - $CPU_IDLE" | bc)
echo "CPU Usage: $CPU_USED%"
echo ""

echo "Memory usage"
echo "-----------------------------------------------------"
total_memory=$(free -m | awk 'NR==2{print $2}')
used_memory=$(free -m | awk 'NR==2{print $3}')
free_memory=$(free -m | awk 'NR==2{print $4}')
percent_memory=$(free -m | awk 'NR==2{printf "%.2f", $3*100/$2}')

echo "Total: $total_memory MB"
echo "Used: $used_memory MB"
echo "free: $free_memory MB"
echo "Usage(%): $percent_memory MB"
echo""

echo "Disk Usage"
echo "-----------------------------------------------------"
disk_total=$(df -h --total | awk '/total/{print $2}')
disk_used=$(df -h --total | awk '/total/{print $3}')
disk_free=$(df -h --total | awk '/total/{print $4}')
percent_diskusage=$(df -h --total | awk '/total/{print $5}')

echo "Total: $disk_total"
echo "Used: $disk_used"
echo "Free: $disk_free"
echo "usage(%): $percent_diskusage"
echo""

echo "top 5 processes by CPU usage"
echo "-----------------------------------------------------"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6
echo ""

echo "top 5 processes by mem usage"
echo "-----------------------------------------------------"
ps -eo pid,comm,%mem --sort=-%mem | head -n 6
