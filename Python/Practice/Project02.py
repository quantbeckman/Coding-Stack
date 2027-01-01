from Project01 import known, reports
days = [(1, 20, -3), (2, 40, 3), (3, 60, 1)]

def replay(rows):
    for prior, cut, move in days:
        p = known(rows, prior, cut)
        held = p is not None and p > 50
        yield cut, held, move if held else 0

if __name__ == "__main__":
    for row in replay(reports):
        print(*row)
