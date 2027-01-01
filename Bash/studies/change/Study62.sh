mkdir -p batch
shopt -s nullglob
paths=(batch/*.csv)
printf 'count=%d\n' "${#paths[@]}"
