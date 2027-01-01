n=0
for q in 2 0 4; do
  ((n += 1))
  (( q == 0 )) && continue
done
echo "$n"
