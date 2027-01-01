names = ["A", "B"]
times = [1, 2]
pairs = [(s, t) for s in names for t in times]
for pair in pairs:
    print(*pair)
