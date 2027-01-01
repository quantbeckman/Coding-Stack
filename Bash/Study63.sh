export LC_ALL=C
mkdir -p quotes
touch quotes/A.csv quotes/.partial.csv
shopt -u dotglob
printf '%s\n' quotes/*.csv
