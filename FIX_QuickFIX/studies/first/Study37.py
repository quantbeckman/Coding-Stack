rows = [{49: "A", 17: "E1"}, {49: "B", 17: "E1"}]
keys = {(m[49], m[17]) for m in rows}
print(len(keys))
