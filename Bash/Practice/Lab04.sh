dir=$(mktemp -d) || exit 1
trap 'rm -rf -- "$dir"' EXIT
cd "$dir" || exit 1
printf '%s\n' 105 '?' |
    awk '
        !/^[0-9]+$/ {
            print "Bad row", NR > "/dev/stderr"
            exit 2
        }
        { print }
    ' 2>job.log |
    sort -n >candidate
status=("${PIPESTATUS[@]}")
printf 'Stages %s\n' "${status[*]}"
cat job.log
if [[ ${status[*]} == '0 0 0' ]]; then
    cat candidate
else
    echo 'Withheld'
fi
