#!/bin/bash

# Check if input file is provided
if [ $# -ne 1 ]; then
    echo "Usage: $0 <input_file>"
    exit 1
fi

INPUT_FILE=$1
OUTPUT_FILE="output.txt"

# Check if file exists
if [ ! -f "$INPUT_FILE" ]; then
    echo "Error: File not found!"
    exit 1
fi

# Clear previous output
> "$OUTPUT_FILE"

TOTAL_LINES=$(wc -l < "$INPUT_FILE")
TOTAL_WORDS=$(wc -w < "$INPUT_FILE")
TOTAL_CHARS=$(wc -m < "$INPUT_FILE")
LONGEST_LINE=$(awk '{ if (length > max) max = length } END { print max }' "$INPUT_FILE")

echo "File Metrics Report" >> "$OUTPUT_FILE"
echo "---------------------" >> "$OUTPUT_FILE"
echo "Total Lines: $TOTAL_LINES" >> "$OUTPUT_FILE"
echo "Total Words: $TOTAL_WORDS" >> "$OUTPUT_FILE"
echo "Total Characters: $TOTAL_CHARS" >> "$OUTPUT_FILE"
echo "Longest Line Length: $LONGEST_LINE" >> "$OUTPUT_FILE"

echo "Metrics calculated successfully."
