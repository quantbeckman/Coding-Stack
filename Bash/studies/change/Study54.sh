IFS= read line <<< 'ABC\X'
printf '<%s>\n' "$line"
