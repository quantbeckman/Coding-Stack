file=ABC.tsv
if [[ $file == "*.tsv" ]]; then
  echo eligible
else
  echo skipped
fi
