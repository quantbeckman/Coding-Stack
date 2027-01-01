expected = 12
received = int("34=14".split("=")[1])
missing = list(range(expected, received))
print(missing)
