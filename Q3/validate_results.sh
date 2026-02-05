#!/bin/bash

# Check if input file is provided
if [ $# -ne 1 ]; then
    echo "Usage: $0 <results_file>"
    exit 1
fi

INPUT_FILE=$1

# Check if file exists
if [ ! -f "$INPUT_FILE" ]; then
    echo "Error: File not found!"
    exit 1
fi

VALID_FILE="valid_results.txt"
INVALID_FILE="invalid_results.txt"

> $VALID_FILE
> $INVALID_FILE

while read -r name score
do
    if [[ "$score" =~ ^[0-9]+$ ]] && [ "$score" -ge 0 ] && [ "$score" -le 100 ]; then
        echo "$name $score" >> $VALID_FILE
    else
        echo "$name $score" >> $INVALID_FILE
    fi
done < "$INPUT_FILE"

echo "Validation completed."
echo "Valid entries stored in $VALID_FILE"
echo "Invalid entries stored in $INVALID_FILE"
