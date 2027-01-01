n=100
if (( n >= 100 )); then
  echo block
elif (( n >= 10 )); then
  echo lot
else
  echo odd
fi
