head = "8=FIX.4.4|35=A|9=39"
tags = [x.split("=")[0] for x in head.split("|")]
print(tags == ["8", "9", "35"])
