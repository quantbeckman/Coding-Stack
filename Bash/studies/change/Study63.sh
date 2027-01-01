export LC_ALL=C
mkdir -p quotes
touch quotes/A.csv quotes/.partial.csv
shopt -s dotglob
printf '%s\n' quotes/*.csv
