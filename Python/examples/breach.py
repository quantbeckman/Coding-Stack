path = [52, None, 49, 47, 51]
for row, price in enumerate(path, start=1):
    if price is None:
        continue
    if price <= 48:
        print("breach", row, price)
        break
else:
    print("no observed breach")

i = 0
while i < len(path) and path[i] is not None:
    i += 1
print("complete prefix", i)
