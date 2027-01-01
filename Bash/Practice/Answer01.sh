expected=2027-01-05
shares=0
rejected=0
while read -r day qty; do
    if [[ $day != "$expected" ]]; then
        printf 'Wrong session %s\n' "$day"
        ((rejected += 1))
        continue
    fi
    ((shares += 10#$qty))
done <<'TRADES'
2027-01-05 12
2027-01-05 08
TRADES

if (( rejected == 0 )); then
    printf '%s %d\n' "$expected" "$shares"
else
    echo 'Report withheld'
fi
