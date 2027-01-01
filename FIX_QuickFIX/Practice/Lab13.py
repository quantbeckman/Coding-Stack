links = {("order", "E2"): "T7",
         ("copy", "C9"): "T7",
         ("copy", "C10"): "T8"}
seen = {}
reports = [("order", "E2", 4),
           ("copy", "C9", 4),
           ("copy", "C10", 2)]
for route, eid, qty in reports:
    trade = links.get((route, eid))
    if trade is None:
        print("unmatched", eid)
        continue
    if seen.setdefault(trade, qty) != qty:
        raise ValueError("check quantity")
print(sorted(seen))
print(sum(seen.values()))
