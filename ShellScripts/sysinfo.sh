#!/bin/bash
# Author: Prateek Singh Negi
# Description: Prints a formatted system information report.

NAME="Prateek Singh Negi"
ROLL="2601410073"

echo "=================================================="
echo " System Report | $NAME | Roll No: $ROLL | $(date)"
echo "=================================================="

echo "--- CPU ---"
echo "Model : $(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
echo "Cores : $(lscpu | awk -F: '/^CPU\(s\):/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"

echo "--- Memory ---"
free -h | awk '/^Mem:/ {print "Total : " $2 "\nUsed  : " $3}'

echo "--- Top 3 Processes by CPU ---"
printf "%-8s %-6s %s\n" "PID" "%CPU" "COMMAND"
ps aux | sort -nrk 3,3 | head -3 | awk '{printf "%-8s %-6s %s\n", $2, $3, $11}'

echo "=================================================="
echo "Report generated successfully."
