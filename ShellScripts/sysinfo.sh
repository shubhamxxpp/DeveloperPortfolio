#!/bin/bash
# Author: Shubham Yadav | Roll No: 2601060202 | Class: BCA (AI & Data Science) Sec B
# Description: Generates a structured system telemetry report.

echo "======================================================================"
echo "SYSTEM REPORT | Name: Shubham Yadav | Roll No: 2601060202 | Date: $(date)"
echo "======================================================================"

# Extract CPU Model Name and Total Logical Cores
CPU_MODEL=$(lscpu | awk -F: '/Model name:/ {gsub(/^[[:space:]]+/, "", $2); print $2; exit}')
CPU_CORES=$(nproc)
echo "CPU Model    : $CPU_MODEL"
echo "CPU Cores    : $CPU_CORES"

# Extract Total and Used Memory via free -h and awk
MEM_STATS=$(free -h | awk '/^Mem:/ {print "Total: " $2 " | Used: " $3}')
echo "Memory Usage : $MEM_STATS"

# Display Top 3 CPU-Consuming Processes
echo ""
echo "Top 3 Processes by CPU Usage:"
ps -eo pid,user,comm,%cpu --sort=-%cpu | head -n 4
echo "======================================================================"
echo "Report generated successfully."
