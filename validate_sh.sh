#!/bin/bash

set -e

echo "Checking Bash syntax..."

find . -type f -name "*.sh" | while read -r file
do
    echo "Validating: $file"
    bash -n "$file"
done

echo "All shell scripts passed syntax validation."
