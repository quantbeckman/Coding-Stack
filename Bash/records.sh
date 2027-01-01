#!/usr/bin/env bash
printf 'ABC\t5025\nXYZ\t5040' > batch.tsv || exit 1
count=0
while IFS= read -r line || [[ -n $line ]]; do
    ((count += 1))
    if [[ $line != *$'\t'* ]]; then
        printf 'Bad row %d\n' "$count" >&2
        exit 2
    fi
    name=${line%%$'\t'*}
    price=${line#*$'\t'}
    printf '%d %s %s\n' "$count" "$name" "$price"
done < batch.tsv
printf 'Rows %d\n' "$count"
