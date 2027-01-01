part = "35=D|55=ABC|"
fields = part.removesuffix("|").split("|")
print(len(fields))
print(repr(fields[-1]))
