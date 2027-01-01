#!/usr/bin/env bash
set -o pipefail
export LC_ALL=C
printf 'XYZ\t9\nABC\t4\nXYZ\t3\n' > feed.tsv || exit 1
cut -f1 feed.tsv | sort | uniq -c
printf 'steps %s\n' "${PIPESTATUS[*]}"
if false | wc -l; then
    printf '%s\n' 'accepted'
else
    printf 'pipeline failed with %d\n' "$?"
fi
