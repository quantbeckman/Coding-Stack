#!/usr/bin/env bash
total=0
count=$(printf 'A\nB\nC\n' | wc -l) || exit 1
printf 'rows=%d\n' "$count"
while read -r n; do
    ((total += n))
done < <(printf '12\n8\n5\n')
printf 'shares=%d\n' "$total"
(
    total=0
    printf 'inside=%d\n' "$total"
)
printf 'outside=%d\n' "$total"
