#!/bin/bash

# Check if input file is provided
if [ $# -ne 1 ]; then
    echo "Usage: $0 <email_file>"
    exit 1
fi

INPUT_FILE=$1

# Check if file exists
if [ ! -f "$INPUT_FILE" ]; then
    echo "Error: File not found!"
    exit 1
fi

VALID_FILE="valid.txt"
INVALID_FILE="invalid.txt"

# Clear old output
> "$VALID_FILE"
> "$INVALID_FILE"

# Simple email regex pattern
PATTERN="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"

while read -r email
do
    if [[ $email =~ $PATTERN ]]; then
        echo "$email" >> "$VALID_FILE"
    else
        echo "$email" >> "$INVALID_FILE"
    fi
done < "$INPUT_FILE"

echo "Email validation completed."
echo "Valid emails stored in $VALID_FILE"
echo "Invalid emails stored in $INVALID_FILE"
