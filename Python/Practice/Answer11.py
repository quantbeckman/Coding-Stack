import numpy as np
from numpy.lib.stride_tricks import (
    sliding_window_view,
)

close = np.array([10, 12, 14, 11, 17, 12])
windows = sliding_window_view(close, 3)
means = windows.mean(axis=1)
signal = windows[:, -1] > means
days = np.arange(2, len(close))

print(windows.tolist())
print(signal.tolist())
print((days[:-1][signal[:-1]] + 1).tolist())
