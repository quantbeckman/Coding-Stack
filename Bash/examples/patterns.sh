#!/usr/bin/env bash
mkdir -p incoming || exit 1
touch incoming/ABC.X.tsv 'incoming/XYZ close.tsv' || exit 1
shopt -s nullglob
inputs=(incoming/*.tsv)
for path in "${inputs[@]}"; do
    base=${path##*/}
    stem=${base%.tsv}
    safe=${stem// /_}
    printf '%s -> %s\n' "$path" "$safe"
done
printf 'files=%d\n' "${#inputs[@]}"
