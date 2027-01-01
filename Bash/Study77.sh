exec 3> audit.txt
echo accepted >&3
echo rejected
exec 3>&-
echo saved
cat audit.txt
