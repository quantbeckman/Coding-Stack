size() {
  echo 450
  return 3
}
n=$(size)
rc=$?
printf '%d %d\n' "$n" "$rc"
