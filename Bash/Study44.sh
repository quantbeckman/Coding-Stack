n=0
for q in 2 0 4; do
  (( q == 0 )) && continue
  ((n += 1))
done
echo "$n"
