root=$(mktemp -d) || exit 1
trap 'rm -rf -- "$root"' EXIT
mkdir "$root/bin" "$root/in"
printf 'ABC 12\n' >"$root/in/close"
cd "$root/bin" || exit 1
env -i PATH=/usr/bin:/bin bash -c '
    [[ -f close ]] || echo "No local close"
    cat "$1/in/close"
' desk "$root"
