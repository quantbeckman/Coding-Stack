seen = {"E1"}
report = {17: "E1", 32: 40}
new = report[17] not in seen
print(report[32] if new else 0)
