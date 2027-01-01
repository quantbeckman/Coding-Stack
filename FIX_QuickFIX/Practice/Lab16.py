book = {"F1": (40, 2500), "F2": (60, 2505)}

def cost():
    assert sum(q for q, p in book.values()) == 100
    return sum(q * (p - 2502) + 10
               for q, p in book.values())

print(cost())
r = {150: "G", 17: "G1", 19: "F2", 31: 2503}
assert r[150] == "G"
q, old = book.pop(r[19])
book[r[17]] = q, r[31]
print(cost())
print(q * (r[31] - old))
