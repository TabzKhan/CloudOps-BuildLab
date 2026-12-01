#!/bin/bash

echo "======== LINUX SERVER HEALTH CHECK ========"

echo ""
echo "Hostname:"
hostname

echo ""
echo "System Uptime:"
uptime

echo""
echo "Memory Usage:"
free -mh

echo ""
echo "Memory Usage Alert:"

MEMORY_USAGE=$(free -m | awk '/Mem:/ {printf "%.0f", ($2 -$ 7)/$2*100}')


if [ "$MEMORY_USAGE" -ge 80 ]; then
	echo "Warning: High Memory usage! ${MEMORY_USAGE}%"
else 
        echo "OK: Memory usage is normal : ${MEMORY_USAGE}%"
fi	

echo""
echo "Disk Usage:"
df -h

echo ""
echo "Disk Usage Alert:"

DISK_USAGE=$(df -P / | awk 'NR==2 {print $5} ' | tr -d '%')

if [ "$DISK_USAGE" -ge 80 ]; then
	echo "Warning: Disk Usage is high ! ${DISK_USAGE}%"
else
        echo "OK: Disk usage is normal : ${DISK_USAGE}%"
fi	
 
echo""
echo "CPU Load:"
cat /proc/loadavg

echo ""
echo "CPU Load Alert:"

CPU_LOAD=$(awk '{print $1}' /proc/loadavg)

if awk -v cpu_load="$CPU_LOAD" 'BEGIN {exit !(cpu_load >= 2.0)}'; then
	echo "Warning: High CPU load!: $CPU_LOAD"
elif awk -v cpu_load="$CPU_LOAD" 'BEGIN {exit !(cpu_load < 2.0)}'; then
        echo "OK: CPU load is normal : $CPU_LOAD"
else
	echo "ERROR: Unable to check CPU load."
fi	


echo ""
echo "CPU Utilization"
top -b -n 1 | less


echo "===== HEALTH CHECK COMPLETE ====="
