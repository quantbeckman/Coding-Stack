venue=''
printf '<%s>\n' "${venue:-LOCAL}"
unset venue
printf '<%s>\n' "${venue:-LOCAL}"
