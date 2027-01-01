printf 'A 8\nB 2\nA 5\n' > lots.txt
awk '$1 == "A" {s += $2} END {print s}' lots.txt
