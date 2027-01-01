size() {
  echo 450
  return 0
}
n=$(size)
rc=$?
printf '%d %d\n' "$n" "$rc"
