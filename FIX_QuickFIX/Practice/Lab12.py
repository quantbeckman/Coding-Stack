live = {"E5": (4, 2502), "E7": (2, 2504)}
cancel = {150: "H", 17: "E8", 19: "E5"}
assert cancel[150] == "H"
q, px = live.pop(cancel[19])
print("reversed", q, q * px)
shares = sum(n for n, p in live.values())
cost = sum(n * p for n, p in live.values())
print("active", shares, cost)
