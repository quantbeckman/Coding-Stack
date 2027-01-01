write() { echo data; echo note >&2; }
write 2>&1 > demo.log
echo file
cat demo.log
