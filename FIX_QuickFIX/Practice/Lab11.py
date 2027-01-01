active = {"E2": (4, 2500)}
changes = [
    {150: "G", 17: "E5", 19: "E2", 31: 2502},
    {150: "G", 17: "E6", 19: "E5", 31: 2501},
]
for r in changes:
    assert r[150] == "G"
    if r[19] not in active:
        print("check", r[17])
        break
    q, old = active.pop(r[19])
    active[r[17]] = (q, r[31])
    print(r[17], q * (r[31] - old))
print(sum(q * p for q, p in active.values()))
