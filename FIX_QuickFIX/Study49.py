raw = b"8=FIX.4.4\x019=5\x0135=0\x01"
frame = raw + b"10=%03d\x01" % (sum(raw) % 256)
buffer = frame + frame[:4]
rest = buffer[len(frame):]
print(len(rest))
