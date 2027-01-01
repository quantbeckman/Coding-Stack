want = {"orders": 41, "copies": 42}
arrivals = [("orders", 42), ("copies", 42)]
for route, seq in arrivals:
    n = want[route]
    if seq > n:
        print(route, "gap", n, seq - 1)
    elif seq == n:
        want[route] += 1
    else:
        print(route, "old", seq)
print(want["orders"], want["copies"])
