#!/usr/bin/env bash
file=sample.txt
printf '%s\n' 5025 5040 > "$file" || exit 1
if [[ ! -f "$file" || ! -s "$file" ]]; then
    printf 'Missing or empty %s\n' "$file" >&2
    exit 2
elif grep -qx '5040' "$file"; then
    printf '%s\n' 'price found'
else
    rc=$?
    printf 'grep status %s\n' "$rc" >&2
    exit "$rc"
fi
