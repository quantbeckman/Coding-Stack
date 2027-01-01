text = "35=D|11=C1|55=ABC|54=1|38=100|40=2|44=25.05|"
for field in text.rstrip("|").split("|"):
    tag, value = field.split("=", 1)
    print(tag, value)
