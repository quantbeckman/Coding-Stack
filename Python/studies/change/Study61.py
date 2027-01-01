class Order:
    lot = 100

a, b = Order(), Order()
Order.lot = 50
print(a.lot, b.lot)
