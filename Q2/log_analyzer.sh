#!/bin/bash

# Check if log file argument is provided
if [ $# -ne 1 ]; then
    echo "Usage: $0 <log_file>"
    exit 1
fi

LOGFILE=$1
DATE=$(date +%Y-%m-%d)
OUTPUT="logsummary_$DATE.txt"

# Check if file exists
if [ ! -f "$LOGFILE" ]; then
    echo "Error: File not found!"
    exit 1
fi

echo "Log Summary Report - $DATE" > $OUTPUT
echo "-----------------------------------" >> $OUTPUT

TOTAL_LINES=$(wc -l < $LOGFILE)
ERROR_COUNT=$(grep -c "ERROR" $LOGFILE)
WARNING_COUNT=$(grep -c "WARNING" $LOGFILE)
INFO_COUNT=$(grep -c "INFO" $LOGFILE)

echo "Total Lines: $TOTAL_LINES" >> $OUTPUT
echo "ERROR Count: $ERROR_COUNT" >> $OUTPUT
echo "WARNING Count: $WARNING_COUNT" >> $OUTPUT
echo "INFO Count: $INFO_COUNT" >> $OUTPUT

echo "Summary written to $OUTPUT"
