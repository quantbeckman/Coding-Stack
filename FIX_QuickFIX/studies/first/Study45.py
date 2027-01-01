book = {"B1": 40, "B2": 80}
row = {279: "1", 278: "B1", 271: 55}
if row[279] == "1" and row[278] in book:
    book[row[278]] = row[271]
print(book)
