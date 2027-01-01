from replay import replay, sample

rows = list(replay(sample))
assert [p for _, _, p in rows] == [0, -310, 0, 90]
assert list(replay([])) == []
assert list(replay(sample[:1])) == [("Mon", False, 0)]
changed = sample[:-1] + [("Thu", 5400, 4000)]
alt = list(replay(changed))
assert alt[:-1] == rows[:-1]
assert alt[-1][1] == rows[-1][1]
assert alt[-1][2] == -1410
free = sum(p for _, _, p in replay(sample, fee=0))
assert free == -200
print("checks passed")
