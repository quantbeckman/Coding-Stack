def audit(**fields):
    for key in sorted(fields):
        print(key, fields[key])

row = {"side": "B", "qty": 8}
audit(**row, venue="X")
