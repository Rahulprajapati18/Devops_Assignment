#!/bin/bash

folder=$1

latest=$(find "$folder" -type f -printf '%T@ %p\n' | sort -nr | head -1 | cut -d' ' -f2-)

echo "Latest file: $latest"

cp "$latest" "$latest.copy"
echo "Copy created: $latest.copy"

echo "Most occurring word:"
tr '[:upper:]' '[:lower:]' < "$latest" | tr -cs '[:alnum:]' '\n' | sort | uniq -c | sort -nr | head -1
