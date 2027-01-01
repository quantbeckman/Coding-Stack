#!/usr/bin/env bash
if (( $# < 1 || $# > 2 )); then
    printf 'Usage: %s SYMBOL [ROWS]\n' "$0" >&2
    exit 2
fi
symbol=$1
rows=${2:-5}
if [[ ! $rows =~ ^[1-9][0-9]{0,3}$ ]]; then
    printf '%s\n' 'Expected 1 to 9999 rows' >&2
    exit 2
fi
printf '%s %d\n' "$symbol" "$rows"
