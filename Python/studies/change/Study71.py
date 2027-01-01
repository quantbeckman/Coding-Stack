raw = "12"
try:
    value = int(raw)
except ValueError:
    print("reject", raw)
else:
    print("accept", value)
