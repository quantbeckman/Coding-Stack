p=(11 13 12 16)
for ((i=2; i<4; i++)); do
  printf '%d\n' "$((p[i]-p[i-1]))"
done
