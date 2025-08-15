#!/bin/bash

# Check if exactly two arguments are provided
if [ $# -ne 2 ]; then
    echo "Usage: $0 <filesdir> <searchstr>"
    exit 1
fi

writefile=$1
writestr=$2

if [ -f "$writefile" ]; then
    echo "File exists"
else
    touch "$writefile"
    echo "File does not exist"
fi

# Count total matching lines
echo "$writestr" > "$writefile"

# Output as per requirement
# echo "The number of files are $file_count and the number of matching lines are $match_count"

