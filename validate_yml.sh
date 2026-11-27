#!/bin/bash

set -e

echo "Checking YAML files..."

find . -type f \( -name "*.yml" -o -name "*.yaml" \) | while read -r file
do
    echo "Validating: $file"
    yamllint "$file"
done

echo "All YAML files passed validation."
