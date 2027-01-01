( exit 3 ) &
first=$!
( exit 0 ) &
second=$!
wait "$first"
rc=$?
wait "$second"
echo "$rc $?"
