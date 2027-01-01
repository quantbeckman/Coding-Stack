flat = "269=0|269=1"
pairs = [x.split("=") for x in flat.split("|")]
print(dict(pairs))
