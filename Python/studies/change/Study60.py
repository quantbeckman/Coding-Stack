rows = [(5, 30), (5, 70), (6, 100)]
best = min(rows, key=lambda x: (x[0], -x[1]))
print(best)
