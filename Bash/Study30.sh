mapfile -t ids <<'END'
ABC
XYZ
END
printf '%q\n' "${ids[@]}"
