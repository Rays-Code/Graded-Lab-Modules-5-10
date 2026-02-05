#!/bin/bash

SOURCE_DIR="testdir"
DEST_DIR="backup"

# Check if source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Source directory not found."
    exit 1
fi

# Create backup directory if it doesn't exist
mkdir -p "$DEST_DIR"

# Move all .txt files
mv "$SOURCE_DIR"/*.txt "$DEST_DIR"/ 2>/dev/null

echo "Files moved successfully to $DEST_DIR."