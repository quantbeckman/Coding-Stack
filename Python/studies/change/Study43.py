def total(*sizes):
    print(len(sizes), sum(sizes))

fills = [2, 6, 9]
total(*fills, 4)
