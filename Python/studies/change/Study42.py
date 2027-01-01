def bill(q, price, /, *, fee=5):
    return q * price + fee

print(bill(8, 120, fee=12))
