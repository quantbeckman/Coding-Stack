exec 3> audit.txt
echo accepted >&3
echo rejected >&3
exec 3>&-
echo saved
cat audit.txt
