delimiter = b"\x01"
raw = delimiter.join([b"35=D", b"55=ABC"])
print(delimiter[0])
print(repr(raw))
