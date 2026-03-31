#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author: [Your Name] | Roll: [Your Roll Number]
# Course: Open Source Software | Chosen Software: Git
# Description: Reads a log file line by line, counts lines
#              containing a keyword, prints the last 5 matches,
#              and retries if the file is empty.
# Usage: ./script4_log_analyzer.sh <logfile> [keyword]
#        Example: ./script4_log_analyzer.sh /var/log/syslog error
# ============================================================

# --- Accept log file path from first argument ---
LOGFILE=$1

# --- Accept keyword from second argument; default to 'error' ---
KEYWORD=${2:-"error"}

# --- Counter variable to track how many matching lines are found ---
COUNT=0

# --- Max retry attempts if file is empty ---
MAX_RETRIES=3
RETRY=0

echo "================================================================"
echo "         LOG FILE ANALYZER"
echo "================================================================"
echo "  Log File : $LOGFILE"
echo "  Keyword  : $KEYWORD"
echo "================================================================"
echo ""

# --- Validate that a log file argument was provided ---
if [ -z "$LOGFILE" ]; then
    echo "  ERROR: No log file specified."
    echo "  Usage: $0 <logfile> [keyword]"
    echo "  Example: $0 /var/log/syslog error"
    exit 1
fi

# --- Check if the file actually exists ---
if [ ! -f "$LOGFILE" ]; then
    echo "  ERROR: File '$LOGFILE' not found."
    echo "  Common log files to try:"
    echo "    /var/log/syslog       (Ubuntu/Debian)"
    echo "    /var/log/messages     (Fedora/RHEL)"
    echo "    /var/log/auth.log     (authentication events)"
    exit 1
fi

# --- Do-while style retry loop: retry if file is empty ---
# Bash doesn't have a native do-while, so we simulate it with a while loop
# and a break statement after the first successful read
while true; do
    # Check if the file has any content (size > 0)
    if [ ! -s "$LOGFILE" ]; then
        RETRY=$((RETRY + 1))
        echo "  WARNING: File '$LOGFILE' is empty. Retry $RETRY of $MAX_RETRIES..."
        sleep 2  # Wait 2 seconds before retrying

        # Exit if max retries exceeded
        if [ "$RETRY" -ge "$MAX_RETRIES" ]; then
            echo "  ERROR: File is still empty after $MAX_RETRIES attempts. Exiting."
            exit 1
        fi
    else
        # File has content — break out of retry loop
        break
    fi
done

echo "  Reading log file..."
echo ""

# --- Temporary file to store matching lines ---
MATCH_FILE=$(mktemp)

# --- Read the log file line by line using a while-read loop ---
while IFS= read -r LINE; do
    # Check if this line contains the keyword (case-insensitive with -i)
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))           # Increment the counter
        echo "$LINE" >> "$MATCH_FILE"  # Save matching line to temp file
    fi
done < "$LOGFILE"

# --- Print the summary of results ---
echo "----------------------------------------------------------------"
echo "  SUMMARY"
echo "----------------------------------------------------------------"
echo "  Keyword  '$KEYWORD'  found  $COUNT  time(s)  in  $LOGFILE"
echo ""

# --- Print the last 5 matching lines using tail ---
if [ "$COUNT" -gt 0 ]; then
    echo "  --- Last 5 Matching Lines ---"
    tail -5 "$MATCH_FILE" | while IFS= read -r MATCH_LINE; do
        # Trim and print each line with an indicator
        echo "  >> $MATCH_LINE"
    done
else
    echo "  No lines matched keyword '$KEYWORD'."
fi

# --- Clean up the temporary file ---
rm -f "$MATCH_FILE"

echo ""
echo "================================================================"
echo "  TIP: For Git-related logs, try searching /var/log/auth.log"
echo "  for 'git' or 'ssh' to see repository access attempts."
echo "================================================================"