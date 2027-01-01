events = [
    ("20270104", {75: "20270104", 17: "E2", 32: 4}),
    ("20270105", {75: "20270105", 17: "E2", 32: 6}),
    ("20270105", {75: "20270104", 17: "E2", 32: 4}),
]
book = {}
for arrived, r in events:
    key = arrived, r[17]
    if book.setdefault(key, r[32]) != r[32]:
        print("check", key[0])
print(sum(book.values()))
