#!/usr/bin/env bash
set -u -o pipefail
export LC_ALL=C
[[ $# == 1 && -f $1 && -r $1 ]] || exit 2
tmp=$(mktemp ./.daily.XXXXXX) || exit 1
trap 'rm -f -- "$tmp"' EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
if awk -f totals.awk < "$1" | sort > "$tmp"; then
    [[ -s $tmp ]] || exit 2
    mv -fT -- "$tmp" daily.tsv || exit 1
else
    printf '%s\n' 'Batch rejected' >&2
    exit 2
fi
