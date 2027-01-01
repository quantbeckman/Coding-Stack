bash -e -c 'if false; then echo yes; fi; echo after'
rc=$?
echo "child=$rc"
