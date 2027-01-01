fills = [
    ("e1", "ABC", 12), ("e2", "ABC", 8),
    ("e2", "ABC", 8), ("e3", "XYZ", 4),
    ("e4", "ABC", -5),
]
seen = set()
book = {}
for key, symbol, qty in fills:
    if key in seen:
        continue
    seen.add(key)
    book[symbol] = book.get(symbol, 0) + qty
for name, size in sorted(book.items()):
    print(name, size)
