msg = {150: "F", 39: "6", 32: 10}
trade = msg[39] in {"1", "2"}
print(msg[32] if trade else 0)
