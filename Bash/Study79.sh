bash -e -c 'false; echo after'
rc=$?
echo "child=$rc"
