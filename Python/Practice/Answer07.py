import numpy as np

lots = np.array([[2, 4, 1],
                 [5, -2, 2]])
move = np.array([3, -2, 1])
assert lots.shape[1:] == move.shape

gain = lots * move
print(gain.tolist())
print(gain.sum(axis=1).tolist())
print(gain.sum(axis=0).tolist())
