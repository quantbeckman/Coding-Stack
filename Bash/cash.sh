#!/usr/bin/env bash
qty=08
px=2515
for raw in "$qty" "$px"; do
    [[ $raw =~ ^[0-9]{1,6}$ ]] || exit 2
done
cents=$((10#$qty * 10#$px))
dollars=$((cents / 100))
remainder=$((cents % 100))
printf 'USD %d.%02d\n' "$dollars" "$remainder"
