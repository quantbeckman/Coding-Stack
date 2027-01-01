import numpy as np

cash = np.array([300, 5, 410])
qty = np.array([3, 0, 4])
price = np.full(qty.shape, np.nan)

np.divide(cash, qty, out=price, where=qty > 0)
print(((qty == 0) & (cash != 0)).sum())
print(price.tolist())
print(np.isfinite(price).sum())
print(f"{cash.sum() / qty.sum():.2f}")
