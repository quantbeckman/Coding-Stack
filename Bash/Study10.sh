seq=42
printf -v id 'T%05d' "$seq"
printf '%s %d\n' "$id" "${#id}"
