#!/bin/bash

INPUT_FILE="input.txt"

# Check if file exists
if [ ! -f "$INPUT_FILE" ]; then
    echo "Input file not found."
    exit 1
fi

# Clear output files
> vowels.txt
> consonants.txt
> mixed.txt

while read -r word
do
    first_char=$(echo "$word" | cut -c1)

    if [[ "$first_char" =~ [AEIOUaeiou] ]]; then
        echo "$word" >> vowels.txt
    elif [[ "$first_char" =~ [A-Za-z] ]]; then
        echo "$word" >> consonants.txt
    else
        echo "$word" >> mixed.txt
    fi
done < "$INPUT_FILE"

echo "Classification completed."