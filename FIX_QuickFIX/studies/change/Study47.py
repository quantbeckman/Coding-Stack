active = {"Q1", "Q2"}
msg = {262: "Q3", 263: "2"}
if msg[263] == "2":
    active.discard(msg[262])
print(sorted(active))
