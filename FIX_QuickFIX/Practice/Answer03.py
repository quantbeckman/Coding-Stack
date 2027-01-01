log = {41: "8", 42: "0", 43: "1",
       44: "8", 45: "0"}
n, end = 41, 42
while n <= end:
    if log[n] == "8":
        print("replay", n)
        n += 1
    elif log[n] in ("0", "1"):
        start = n
        while n <= end and log[n] in ("0", "1"):
            n += 1
        print("gap", start, n)
    else:
        raise ValueError("unhandled message")
