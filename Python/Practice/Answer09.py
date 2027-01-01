import numpy as np

raw = np.array([100, 103, 102, 105])
late = raw[-2:].copy()
print(np.shares_memory(raw, late))
late += 10

print(raw.tolist())
print(late.tolist())
print((late - raw[-2:]).tolist())
