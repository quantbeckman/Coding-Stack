from decimal import Decimal

line = " ABC,12,51.25 \n"
symbol, qty, price = line.strip().split(",")
shares = int(qty)
amount = Decimal(price) * shares
print(symbol.lower(), type(qty).__name__)
print(f"{amount:.2f}")
