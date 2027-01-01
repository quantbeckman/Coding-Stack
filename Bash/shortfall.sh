#!/usr/bin/env bash
set -u
qty=(40 60)
price=(2500 2505)
shares=0
total=0
[[ ${#qty[@]} == ${#price[@]} ]] || exit 2
for i in "${!qty[@]}"; do
    (( shares += qty[i] ))
    (( total += qty[i] * (price[i] - 2502) + 10 ))
done
(( shares == 100 )) || exit 3
LC_ALL=C awk -v n="$shares" -v c="$total" 'BEGIN {
    printf "%d %.2f\n", c, 10000 * c / (2502 * n)
}'
