#!/bin/bash

read -p "enter filename:" file1
cat "$file1"

read -p "enter second filename:" file2
cat "$file2"


if [[ -f "$file1" && -f "$file2" ]]; then

    size1=$(stat -c%s "$file1")
    size2=$(stat -c%s "$file2")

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
