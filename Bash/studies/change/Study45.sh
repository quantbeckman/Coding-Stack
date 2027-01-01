for v in A B; do
  for n in 1 2; do
    echo "$v-$n"
    break 2
  done
done
