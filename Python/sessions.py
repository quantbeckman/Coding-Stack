import pandas as pd

bars = pd.DataFrame({
    "day": ["Mon", "Tue", "Wed", "Thu"],
    "open": [49, 52, 50, 54],
    "close": [51, 49, 53, 55],
}).set_index("day")
signal = bars["close"] > 50
held = signal.shift(1, fill_value=False)
bars["pnl"] = (bars["close"] - bars["open"]) * held
bars["mean2"] = bars["close"].rolling(2).mean()
print(bars.loc[held, ["pnl", "mean2"]])
print(bars.iloc[-1]["close"], bars["pnl"].sum())
