rows = [("A", 25), ("B", 40), ("A", 26)]
last = {s: p for s, p in reversed(rows)}
print(last["A"])
