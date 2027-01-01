left=7
until (( left <= 0 )); do
  printf '%d\n' "$left"
  ((left -= 3))
done
echo finished
