ack = {35: "8", 150: "0", 39: "0"}
fill = {35: "8", 150: "F", 39: "2", 32: 3}
reject = {35: "9", 39: "2", 434: "1"}
reports = [ack, fill, reject]
qty = sum(r[32] for r in reports
          if r[35] == "8" and r[150] == "F")
print(qty)
if reports[-1][39] == "2" and qty != 3:
    print("find trade")
else:
    print("matched")
