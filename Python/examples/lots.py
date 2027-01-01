cash = 65_000
price = 5_000
fee = 35
shares, left = divmod(cash - fee, price)
gain = shares * (5_125 - price) - 2 * fee
print(shares, left)
print(f"Profit = {gain / 100:.2f} USD")
