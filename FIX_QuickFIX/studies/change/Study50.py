raw = b"95=3\x0196=A\x01B\x01"
size, data = raw.split(b"\x01", 1)
n = int(size.split(b"=")[1])
value = data.split(b"=", 1)[1]
print(repr(value.split(b"\x01")[0]))
