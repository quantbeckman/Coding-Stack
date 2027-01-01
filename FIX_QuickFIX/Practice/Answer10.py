current = "A1"
no = {35: "9", 11: "R1", 41: "A1", 434: "2"}
yes = {35: "8", 11: "R1", 41: "A1", 150: "5"}
reply = yes
assert reply[41] == current
if reply[35] == "8" and reply[150] == "5":
    current = reply[11]
else:
    assert reply[35] == "9" and reply[434] == "2"
request = {35: "G", 11: "R2", 41: current}
print(request[11], request[41])
