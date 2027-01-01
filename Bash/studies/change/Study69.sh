printf 'A 8\nB 2\nA 5\n' > lots.txt
awk '$2 >= 6 {s += $2} END {print s}' lots.txt
