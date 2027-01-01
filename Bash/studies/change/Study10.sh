seq=42
printf -v id 'T%08d' "$seq"
printf '%s %d\n' "$id" "${#id}"
