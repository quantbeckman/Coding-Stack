printf 'ABC\n' | grep -q ABC | cat
st=("${PIPESTATUS[@]}")
printf '%s\n' "${st[*]}"
