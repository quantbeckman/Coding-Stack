order = {"T7": 4, "T8": 6}
copy = {"T7": 5, "T8": 5}
net = 0
distance = 0
for trade in sorted(order.keys() | copy.keys()):
    a = order.get(trade, 0)
    b = copy.get(trade, 0)
    diff = a - b
    if diff:
        print(trade, diff)
    net += diff
    distance += abs(diff)
print(net, distance)
