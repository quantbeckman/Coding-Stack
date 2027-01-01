def book():
    pos = 0
    while True:
        change = yield pos
        pos += change

g = book()
print(next(g), g.send(8), g.send(-3))
