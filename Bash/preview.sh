#!/usr/bin/env bash
preview() {
    local rows=$1 file=$2
    [[ -r $file && -f $file ]] || return 3
    head -n "$rows" -- "$file"
}
rows=5
while getopts ':n:' opt; do
    case "$opt" in
        n) rows=$OPTARG ;;
        *) printf 'Use -n COUNT\n' >&2; exit 2 ;;
    esac
done
shift "$((OPTIND - 1))"
[[ $# == 1 && $rows =~ ^[1-9][0-9]{0,3}$ ]] || exit 2
preview "$rows" "$1" || exit "$?"
