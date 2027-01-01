import numpy as np
from numpy.lib.stride_tricks import (
    sliding_window_view,
)

marks = np.arange(6, dtype=np.int64)
view = sliding_window_view(marks, 3)
saved = view.copy()

print(marks.nbytes, view.nbytes, saved.nbytes)
print(np.shares_memory(marks, view))
print(np.shares_memory(marks, saved))
print(marks.nbytes + saved.nbytes)
