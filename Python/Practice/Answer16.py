import pandas as pd

times = pd.to_datetime([
    "2027-01-04 10:00:20",
    "2027-01-04 10:00:59",
    "2027-01-04 10:01:00",
    "2027-01-04 10:01:12",
])
tick = pd.Series([100, 101, 108, 106], index=times)
bars = tick.resample(
    "1min", label="right", closed="right"
).ohlc()

for t, row in bars.iterrows():
    print(t.strftime("%H:%M"), *row.tolist())
