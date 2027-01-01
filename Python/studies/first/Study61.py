class Order:
    lot = 100

a, b = Order(), Order()
a.lot = 20
Order.lot = 50
print(a.lot, b.lot)
