IFS=, read -r a b c <<< 'ABC,9,50'
printf '[%s][%s]\n' "$a" "$b"
