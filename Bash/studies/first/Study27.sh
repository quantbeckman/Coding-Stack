a=(20 21 22)
unset 'a[1]'
a+=(23)
printf 'n=%d\n' "${#a[@]}"
printf 'index=%s\n' "${!a[@]}"
