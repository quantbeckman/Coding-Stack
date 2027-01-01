raw='qty=42x'
pattern='^[0-9]+$'
if [[ $raw =~ $pattern ]]; then
  echo match
else
  echo reject
fi
