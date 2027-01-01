rows = [("0", 25), ("1", 27), ("0", 26)]
bids = [p for side, p in rows if side in {"0", "1"}]
print(max(bids))
