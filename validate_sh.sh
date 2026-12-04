#!/usr/bin/env bash

set -Eeuo pipefail

echo "Checking Bash syntax..."

count=0

while IFS= read -r -d '' file; do
    echo "::group::Validating: $file"
    bash -n "$file"
    echo "PASS: $file"
    echo "::endgroup::"
    ((count += 1))
done < <(find . -type f -name "*.sh" -print0)

if (( count == 0 )); then
    echo "No shell scripts found."
else
    echo "All $count shell scripts passed syntax validation."
fi
