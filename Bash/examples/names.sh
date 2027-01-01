#!/usr/bin/env bash
files=("ABC close.tsv" "XYZ.tsv")
files+=("rates*.tsv")
printf 'count=%d\n' "${#files[@]}"
printf 'first=%s\n' "${files[0]}"
for file in "${files[@]}"; do
    printf '<%s>\n' "$file"
done
declare -A venue=([ABC]=XNAS [XYZ]=XNYS)
for symbol in ABC XYZ OTHER; do
    printf '%s %s\n' "$symbol" "${venue[$symbol]:-missing}"
done
