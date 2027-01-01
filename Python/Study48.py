fees = []
for c in [1, 2, 3]:
    fees.append(lambda q: c * q)
print([f(10) for f in fees])
