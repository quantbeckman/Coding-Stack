events = [("DESK", 2), ("SIM", 2)]
keys = {(sender, seq) for sender, seq in events}
print(len(keys))
