market=OPEN
q=0
if [[ $market == OPEN || $q -gt 0 ]]; then
  echo pass
else
  echo stop
fi
