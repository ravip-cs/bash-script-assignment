#!/bin/bash

# q3_log_analyzer.sh
# Analyze log file statistics

read -p "Enter log file path: " logfile

if [ ! -f "$logfile" ]; then
    echo "File not found!"
    exit 1
fi

echo "========== LOG ANALYSIS =========="

echo "Total Lines: $(wc -l < "$logfile")"
echo "Error Count: $(grep -i "error" "$logfile" | wc -l)"
echo "Warning Count: $(grep -i "warning" "$logfile" | wc -l)"

echo "Last 10 Lines:"
tail -10 "$logfile"

echo "Most Frequent IP (if present):"
grep -Eo '([0-9]{1,3}\.){3}[0-9]{1,3}' "$logfile" | \
sort | uniq -c | sort -nr | head -1

echo "=================================="
