order = {40: "2", 38: "100", 44: "25.05"}
missing = order[40] == "2" and 44 not in order
print("price required" if missing else "price set")
