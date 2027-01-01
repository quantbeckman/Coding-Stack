BEGIN { FS = "\t" }
NF != 3 || $1 !~ /^[A-Z][A-Z][A-Z]$/ ||
  $2 !~ /^[1-9][0-9]*$/ || $3 !~ /^[1-9][0-9]*$/ ||
  $2 > 10000 || $3 > 100000 || NR > 100000 {
    printf "Invalid row %d\n", NR > "/dev/stderr"
    bad = 1
    exit 2
}
{ qty[$1] += $2; gross[$1] += $2 * $3 }
END {
    if (bad || !NR) exit 2
    for (s in qty)
        printf "%s\t%.0f\t%.0f\n", s, qty[s], gross[s]
}
