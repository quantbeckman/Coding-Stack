dir=$(mktemp -d) || exit 1
trap 'rm -rf -- "$dir"' EXIT
exec 8>"$dir/run.lock"
exec 9>"$dir/run.lock"
flock -x 8 || exit 1

attempt() {
    if flock -n -E 75 9; then
        echo 'Second job admitted'
        flock -u 9
    else
        rc=$?
        printf 'Second job status %d\n' "$rc"
    fi
}
attempt
# Keep descriptor 8 locked.
attempt
