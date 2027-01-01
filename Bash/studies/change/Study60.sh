shopt -u lastpipe
n=0
printf '4\n6\n' | while read -r q; do
  ((n += q))
done
echo "$n"
