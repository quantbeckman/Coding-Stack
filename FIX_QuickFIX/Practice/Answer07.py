events = [
    ("North", 1, 42, "E2", 4),
    ("North", 2, 42, "E2", 4),
    ("South", 1, 42, "E2", 4),
]
ledger = {}
for firm, socket, seq, eid, q in events:
    key = firm, socket, eid
    if ledger.setdefault(key, q) != q:
        raise ValueError("check trade")
print(len(ledger))
print(sum(ledger.values()))
