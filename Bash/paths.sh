#!/usr/bin/env bash
symbol=ABC
folder=quotes
file="$folder/${symbol} close.txt"
mkdir -p -- "$folder" || exit 1
printf '%s\n' 5025 5040 > "$file" || exit 1
printf 'Reading %s\n' "$file"
cat -- "$file"
printf '%s\n' '$file' "$file"
