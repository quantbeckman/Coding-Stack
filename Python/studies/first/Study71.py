raw = "12.5"
try:
    value = int(raw)
except ValueError:
    print("reject", raw)
else:
    print("accept", value)
