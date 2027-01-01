sent = {7: "Logon", 8: "Order"}
reject = {35: "3", 34: 10, 45: 8}
print(sent.get(reject[45], "unknown"))
