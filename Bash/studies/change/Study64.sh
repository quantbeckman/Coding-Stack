mkdir -p ticks
touch ticks/$'day\n1' 'ticks/day 2'
n=0
while IFS= read -r -d '' p; do
  ((n += 1))
done < <(find ticks -type f -print0)
echo "$n"
