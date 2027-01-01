header = b"8=FIX.4.4\x019=5\x01"
body = b"35=0\x01"
raw = header + body
last = b"10=%03d\x01" % (sum(raw) % 256)
buffer = raw + last[:3]
print(len(buffer) >= len(header) + 5 + 7)
