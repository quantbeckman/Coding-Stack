import numpy as np

qty = np.array([12, 8])
start = np.array([50.00, 25.00])
end = np.array([51.25, 24.50])
change = end - start
print(change.shape, change.dtype)
print(qty * change, qty @ change)
print(np.array([[12], [8]]) * change)
