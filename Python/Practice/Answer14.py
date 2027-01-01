import pandas as pd

orders = pd.DataFrame({"t": [9, 18, 25]})
quotes = pd.DataFrame({
    "seen": [10, 18, 27],
    "ask": [100, 104, 101],
})
matched = pd.merge_asof(
    orders, quotes,
    left_on="t", right_on="seen",
    direction="backward",
    tolerance=8, allow_exact_matches=False,
)
print(matched.ask.tolist())
print((matched.t - matched.seen).tolist())
