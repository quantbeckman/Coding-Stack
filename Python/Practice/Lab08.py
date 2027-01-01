import numpy as np

cash = np.array([300, 0, 410])
qty = np.array([3, 0, 4])
price = np.full(qty.shape, np.nan)

np.divide(cash, qty, out=price, where=qty > 0)
print(price.tolist())
print(np.isfinite(price).sum())
print(f"{cash.sum() / qty.sum():.2f}")
