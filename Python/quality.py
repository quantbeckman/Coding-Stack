from math import isfinite

def parse(raw):
    if not raw.strip():
        raise ValueError("empty")
    x = float(raw)
    if not isfinite(x) or x <= 0:
        raise ValueError("invalid price")
    return x

for i, raw in enumerate(["50", "", "oops", "nan"], 1):
    try:
        p = parse(raw)
    except ValueError as error:
        print("reject", i, error)
    else:
        print("accept", i, p)
