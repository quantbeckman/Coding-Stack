import pandas as pd

shares = pd.Series({"ALFA": 10, "BETA": 4})
moves = pd.Series({"BETA": -3, "GAMA": 2,
                   "ALFA": 2})
gain = shares * moves
held = gain.reindex(shares.index)

print(gain.index[gain.isna()].tolist())
print(held.sum())
print(held.sum(min_count=len(held)))
