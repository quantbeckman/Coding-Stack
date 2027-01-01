export LC_ALL=C
printf 'A\nB\nA\n' | sort | uniq -c
