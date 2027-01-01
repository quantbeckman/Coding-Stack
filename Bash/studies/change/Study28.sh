a=("ABC X" "DEF Y")
IFS=,
printf '[%s]\n' "${a[*]}"
