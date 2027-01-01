probe = {35: "1", 112: "P7"}
reply = {35: "0", 112: "P7"}
matched = reply.get(112) == probe[112]
print(reply[35] == "0" and matched)
