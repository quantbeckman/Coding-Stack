printf 'ABC\n' | grep -q XYZ | cat
st=("${PIPESTATUS[@]}")
printf '%s\n' "${st[*]}"
