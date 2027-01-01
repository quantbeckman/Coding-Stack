#!/usr/bin/env bash
{
    printf '%s\n' 5025 5040
    printf '%s\n' 'price missing on row 3' >&2
} > prices.txt 2> warnings.txt
printf '%s\n' 5050 >> prices.txt
wc -l < prices.txt
cat warnings.txt
