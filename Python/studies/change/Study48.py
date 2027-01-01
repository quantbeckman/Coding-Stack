fees = []
for c in [1, 2, 3]:
    fees.append(lambda q, c=c: c * q)
print([f(10) for f in fees])
