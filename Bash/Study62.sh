mkdir -p batch
shopt -u nullglob
paths=(batch/*.csv)
printf 'count=%d\n' "${#paths[@]}"
