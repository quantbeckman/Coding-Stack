IFS=, read -r a b <<< 'ABC,9,50'
printf '[%s][%s]\n' "$a" "$b"
