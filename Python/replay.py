def replay(bars, threshold=5000, fee=5):
    previous = None
    for day, opening, close in bars:
        if min(opening, close) <= 0 or fee < 0:
            raise ValueError(day)
        held = previous is not None and previous > threshold
        net = close - opening - 2 * fee if held else 0
        yield day, held, net
        previous = close

sample = [("Mon", 4900, 5100), ("Tue", 5200, 4900),
          ("Wed", 5000, 5300), ("Thu", 5400, 5500)]
if __name__ == "__main__":
    rows = list(replay(sample))
    print(*rows, sep="\n")
    print(sum(net for _, _, net in rows))
