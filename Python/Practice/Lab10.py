import numpy as np

value = np.array([100, 108, 105, 99, 103])
peak = np.maximum.accumulate(value)
gap = peak - value
i = int(gap.argmax())

print(peak.tolist())
print(gap.tolist())
print(i, gap[i])
print(f"{gap[i] / peak[i]:.2%}")
