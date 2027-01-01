shopt -u lastpipe
n=0
while read -r q; do
  ((n += q))
done < <(printf '4\n6\n')
echo "$n"
