book = {"B1": 40, "B2": 60}
row = {279: "2", 278: "B1"}
if row[279] == "2":
    del book[row[278]]
print(sum(book.values()))
