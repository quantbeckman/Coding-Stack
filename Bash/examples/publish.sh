#!/usr/bin/env bash
set -u
dest=demo_report.txt
tmp=$(mktemp ./.report.XXXXXX) || exit 1
cleanup() { rm -f -- "$tmp"; }
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
printf '%s\n' "${1:-valid}" > "$tmp" || exit 1
grep -qx valid "$tmp" || exit 2
mv -fT -- "$tmp" "$dest" || exit 1
printf 'Published %s\n' "$dest"
