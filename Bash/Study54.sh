IFS= read -r line <<< 'ABC\X'
printf '<%s>\n' "$line"
