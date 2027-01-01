a = b"55=ABC\x01"
b = b"55=CBA\x01"
print(a == b)
print(sum(a) % 256 == sum(b) % 256)
