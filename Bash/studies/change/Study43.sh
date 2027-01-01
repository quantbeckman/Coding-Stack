left=0
until (( left <= 0 )); do
  printf '%d\n' "$left"
  ((left -= 3))
done
echo finished
