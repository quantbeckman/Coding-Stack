#!/usr/bin/env bash
set -o pipefail
export LC_ALL=C
awk '
  NF != 3 || $2 !~ /^[1-9][0-9]*$/ ||
      $3 !~ /^[1-9][0-9]*$/ { bad=1; exit 2 }
  { qty[$1] += $2; cost[$1] += $2 * $3 }
  END {
    if (bad) exit 2
    for (s in qty) printf "%s %.2f\n", s, cost[s]/qty[s]
  }
' <<'FILLS' | sort
ABC 2 1000
XYZ 4 2000
ABC 3 1010
FILLS
