printf 'old\n' > report.txt
printf 'good\n' > stage.txt
if grep -Fxq good stage.txt; then
  mv -fT -- stage.txt report.txt
else
  echo rejected
fi
cat report.txt
