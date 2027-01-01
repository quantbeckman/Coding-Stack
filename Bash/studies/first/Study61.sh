: > incoming.tsv
if [[ -f incoming.tsv ]]; then
  echo ready
else
  echo waiting
fi
