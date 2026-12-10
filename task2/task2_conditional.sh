#!/bin/bash

# Ask for the first filename
echo "Enter the first filename:"
read -p "enter filename:" file1
cat "$file1"

# Ask for the second filename
echo "Enter the second filename:"
read -p "enter second filename:" file2
cat "$file2"

# Check whether both files exist
if [[ -f "$file1" && -f "$file2" ]]; then

    # Get the file sizes
    size1=$(stat -c%s "$file1")
    size2=$(stat -c%s "$file2")

    # Compare file sizes
    if [[ $size1 -gt $size2 ]]; then
        echo "$file1 is larger than $file2"

    elif [[ $size1 -lt $size2 ]]; then
        echo "$file2 is larger than $file1"

    else
        echo "Both files have the same size"
    fi

else
    echo "Error: One or both files do not exist"
fi
