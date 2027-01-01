declare -A lot=([ABC]=100 [XYZ]=10)
symbol=DEF
printf '%s\n' "${lot[$symbol]:-1}"
