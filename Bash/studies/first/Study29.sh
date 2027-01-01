declare -A lot=([ABC]=100 [XYZ]=10)
symbol=XYZ
printf '%s\n' "${lot[$symbol]:-1}"
