expected = 12
received = int("34=12".split("=")[1])
missing = list(range(expected, received))
print(missing)
