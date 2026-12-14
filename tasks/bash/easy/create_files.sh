#!/bin/bash

# Bash - Easy

set -eu

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
mkdir -p files
cd files

for file in file1.txt file2.txt file3.txt; do
    printf 'Hello Shell!\n' > "$file"
    cat "$file"
done
