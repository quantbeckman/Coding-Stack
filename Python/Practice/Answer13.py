import pandas as pd

fills = pd.DataFrame({
    "stock": ["ALFA", "ALFA", "BETA"],
    "qty": [20, 30, 10],
})
fees = pd.DataFrame({
    "stock": ["ALFA", "BETA", "ALFA"],
    "rate": [2, 1, 2],
})

try:
    fees = fees.drop_duplicates()
    joined = fills.merge(
        fees, on="stock", how="left",
        validate="many_to_one",
    )
except pd.errors.MergeError:
    print("repeat rate")
else:
    print(joined.qty.sum())
    print((joined.qty * joined.rate).sum())
