from datetime import date

bars = [
    ("2027-01-04", 49, 51),
    ("2027-01-06", 50, 53),
    ("2027-01-05", 52, 49),
    ("2027-01-07", 54, 55),
]
book = {}
for stamp, start, end in reversed(bars):
    day = date.fromisoformat(stamp)
    if day in book:
        raise ValueError(stamp)
    book[day] = start, end

held = False
for day in sorted(book):
    start, end = book[day]
    if held:
        print(day, end - start)
    held = end > 51
