row=ABC-405
re='^([A-Z]+)-([0-9]+)$'
if [[ $row =~ $re ]]; then
  printf '%s\n' "${BASH_REMATCH[2]}"
fi
