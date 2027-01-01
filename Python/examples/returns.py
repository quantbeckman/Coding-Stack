prices = [52, 50, 51, 53, 54]
returns = []
for i in range(1, len(prices)):
    before = prices[i - 1]
    after = prices[i]
    r = after / before - 1
    returns.append(r)
    print(i, f"{r:.2%}")

wealth = 1.0
for r in returns:
    wealth *= 1 + r
print(f"{wealth - 1:.2%}")
