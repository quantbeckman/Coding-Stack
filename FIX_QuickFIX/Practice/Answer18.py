trades = [
    (100, 108, 4),
    (109, 114, 2),
]
cut = 110
bought = sum(q for trade, seen, q in trades
             if trade < cut)
known = sum(q for trade, seen, q in trades
            if seen < cut)
print(bought, known)
print(bought - known)
