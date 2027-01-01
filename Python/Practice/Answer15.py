import pandas as pd

n = ["stock", "day"]
grid = pd.MultiIndex.from_product(
    [["ALFA", "BETA"], [1, 2, 3]], names=n
)
raw = pd.Series({
    ("ALFA", 1): 51, ("ALFA", 2): 49,
    ("ALFA", 3): 53, ("BETA", 1): 54,
    ("BETA", 2): 51, ("BETA", 3): 52,
})
close = raw.reindex(grid).astype(float)
prior = close.groupby(level="stock").shift()
usable = prior.gt(50) & close.notna()

print(prior.loc["BETA"].tolist())
print(usable.index[usable].tolist())
