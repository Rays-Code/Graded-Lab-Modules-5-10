#!/bin/bash

DIR1="dirA"
DIR2="dirB"
OUTPUT="output.txt"

# Check if directories exist
if [ ! -d "$DIR1" ] || [ ! -d "$DIR2" ]; then
    echo "One or both directories do not exist."
    exit 1
fi

# Clear previous output
> "$OUTPUT"

echo "Directory Synchronization Report" >> "$OUTPUT"
echo "----------------------------------" >> "$OUTPUT"

echo "Files only in $DIR1:" >> "$OUTPUT"
comm -23 <(ls "$DIR1" | sort) <(ls "$DIR2" | sort) >> "$OUTPUT"
echo "" >> "$OUTPUT"

echo "Files only in $DIR2:" >> "$OUTPUT"
comm -13 <(ls "$DIR1" | sort) <(ls "$DIR2" | sort) >> "$OUTPUT"
echo "" >> "$OUTPUT"

echo "Common files:" >> "$OUTPUT"
comm -12 <(ls "$DIR1" | sort) <(ls "$DIR2" | sort) >> "$OUTPUT"

echo "Synchronization report saved in $OUTPUT"
