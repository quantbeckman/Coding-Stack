size, bought = 10, 4
trade = {150: "F", 39: "E", 32: 2, 38: 10}
replace = {150: "5", 38: 9, 14: 6}
for r in [trade, replace]:
    if r[150] == "F":
        assert r[38] == size
        bought += r[32]
    elif r[150] == "5":
        assert r[14] == bought
        size = r[38]
    print(size, bought, size - bought)
