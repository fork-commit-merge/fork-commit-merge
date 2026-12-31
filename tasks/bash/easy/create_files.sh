#!/bin/bash

# Bash - Easy

# TODO: Write the Bash script requested in the issue description
# Create 5 text files with sequential names
for i in {1..5}; do
    touch "file${i}.txt"
    echo "This is file ${i}" > "file${i}.txt"
done

echo "Created 5 files: file1.txt to file5.txt"