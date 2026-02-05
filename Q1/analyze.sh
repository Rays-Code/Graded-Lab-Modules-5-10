#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Error: Exactly one argument required."
    exit 1
fi

path="$1"

if [ ! -e "$path" ]; then
    echo "Error: Path does not exist."
    exit 1
fi

if [ -f "$path" ]; then
    echo "File detected."
    wc "$path"

elif [ -d "$path" ]; then
    echo "Directory detected."
    total_files=$(find "$path" -type f | wc -l)
    txt_files=$(find "$path" -type f -name "*.txt" | wc -l)

    echo "Total files: $total_files"
    echo ".txt files: $txt_files"

else
    echo "Unknown type."
fi
