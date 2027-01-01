def read(x):
    try:
        return int(x)
    except ValueError as err:
        raise RuntimeError("row 8") from None

try:
    read("x")
except RuntimeError as err:
    print(err, type(err.__cause__).__name__)
