#!/bin/bash
# Author: Anshika Singh (Roll No: 2601060260)
# Purpose: Print a formatted system information report.

echo "Student: Anshika Singh | Roll No: 2601060260 | Date: $(date)"
echo "======================================================"

echo "CPU Model & Cores"
model=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
echo "  Model: $model"
echo "  Cores: $(nproc)"

echo "Memory Usage"
free -h | awk '/^Mem:/ {print "  Total Memory: " $2 "\n  Used Memory: " $3}'

echo "Top 3 Processes by CPU Usage"
ps -eo pcpu,comm --no-headers | sort -rn | head -3 | awk '{printf "  %s (CPU: %s%%)\n", $2, $1}'

echo "======================================================"
echo "Report generated successfully."
