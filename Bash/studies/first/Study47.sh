set -- OUTER
report() {
  printf '%s\n' "$1"
}
report INNER
printf '%s\n' "$1"
