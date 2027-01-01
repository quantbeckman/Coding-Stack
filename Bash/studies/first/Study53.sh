write() { echo data; echo note >&2; }
write > demo.log 2>&1
echo file
cat demo.log
