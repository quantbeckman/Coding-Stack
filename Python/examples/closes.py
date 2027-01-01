prices = [52, 50, 51, 53]
snapshot = prices.copy()
alias = prices
alias.append(54)
print(prices[0], prices[-1], len(prices))
print(prices[1:4], prices[-3:], prices[::2])
print(snapshot)
