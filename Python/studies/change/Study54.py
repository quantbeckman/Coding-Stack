names = ["A", "B"]
times = [1, 2]
pairs = [(s, t) for t in times for s in names]
for pair in pairs:
    print(*pair)
