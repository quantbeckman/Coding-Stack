names = ["ABC", "DEF", "XYZ"]
sizes = [15, 0, -4]
pairs = list(zip(names, sizes, strict=True))
active = {s: q for s, q in pairs if q != 0}
units = [abs(q) for q in active.values()]
sides = {"long" if q > 0 else "short"
         for q in active.values()}
ranked = sorted(active, key=lambda s: abs(active[s]),
                reverse=True)
print(active, sum(units), sorted(sides), ranked)
