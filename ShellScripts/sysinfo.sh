#!/bin/bash
# Author: Shivanjal Gupta

echo "=================================="
echo "SYSTEM INFORMATION REPORT"
echo "Name: Shivanjal Gupta"
echo "Roll Number: 2601420012"
echo "Date: $(date)"
echo "=================================="

echo "CPU Information:"
lscpu | grep "Model name:"
lscpu | grep "Core(s) per socket:"

echo "Memory Information:"
free -h | awk '/Mem:/ {print "Total:", $2, "Used:", $3}'

echo "Top 3 Processes by CPU Usage:"
ps -eo pid,comm,%cpu --no-headers | sort -k3 -nr | head -3

echo "=================================="
echo "Report generated successfully."
