from decimal import Decimal as D
trades = [(40, D("25.00")), (60, D("25.05"))]
cash = sum(q * p for q, p in trades)
qty = sum(q for q, p in trades)
print(cash / qty)
