: > incoming.tsv
if [[ -s incoming.tsv ]]; then
  echo ready
else
  echo waiting
fi
