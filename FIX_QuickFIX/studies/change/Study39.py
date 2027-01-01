fills = {"E1": 40, "E2": 60}
event = {150: "H", 17: "E3", 19: "E1"}
position = sum(fills.values())
print(position - fills[event[19]])
