orders = [(5, 3), (6, 2), (5, 1)]
def priority(row):
    price, seq = row
    return -price, -seq

print(sorted(orders, key=priority))
