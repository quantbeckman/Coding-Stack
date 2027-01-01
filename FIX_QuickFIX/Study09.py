raw = b"8=FIX.4.4\x019=5\x0135=0\x01"
value = sum(raw) % 256
print(f"10={value:03d}")
