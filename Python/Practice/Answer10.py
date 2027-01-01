import numpy as np

value = np.array([100, 92, 150, 140, 150])
peak = np.maximum.accumulate(value)
gap = peak - value
i = int((gap / peak).argmax())

print(peak.tolist())
print(gap.tolist())
print(i, gap[i])
print(f"{gap[i] / peak[i]:.2%}")
