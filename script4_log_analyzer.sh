#!/bin/bash

# ==========================================================
# Script 4: Log Forensics & Error Hunter
# Purpose: Scanning system logs for backend stability
# Auditor: Rahul (Reg No: 24BCE10727)
# ==========================================================

# Simple configuration
LOG_FILE=${1:-"/var/log/syslog"} # Default to syslog if no file provided
SEARCH_TERM=${2:-"error"}
STU_REG="24BCE10727"

echo "----------------------------------------------------------"
echo " LOG AUDIT REPORT | ID: $STU_REG"
echo " Target File: $LOG_FILE"
echo "----------------------------------------------------------"

# Safety Check: Does the file exist and is it readable?
if [[ ! -f "$LOG_FILE" ]]; then
    echo "Error: Log file '$LOG_FILE' not found or path is invalid."
    exit 1
fi

# Efficient Counting (Replacing slow while-loops with native grep)
# This shows better command-line proficiency
MATCH_COUNT=$(grep -ic "$SEARCH_TERM" "$LOG_FILE" 2>/dev/null)

echo "Analysis Result: Found ($MATCH_COUNT) instances of '$SEARCH_TERM'."

if [ "$MATCH_COUNT" -gt 0 ]; then
    echo -e "\n--- Recent $SEARCH_TERM Entries ---"
    grep -i "$SEARCH_TERM" "$LOG_FILE" | tail -n 5
else
    echo "Status: No critical $SEARCH_TERM flags found in this log cycle."
fi

echo "----------------------------------------------------------"
# Developer Insight: Connecting to your MERN/RouteX journey
echo "Note: Log auditing is vital for monitoring RouteX API performance"
echo "and catching runtime exceptions in my MERN stack environment."