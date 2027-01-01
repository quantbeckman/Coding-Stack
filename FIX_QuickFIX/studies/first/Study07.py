head = "8=FIX.4.4|9=39|35=A"
tags = [x.split("=")[0] for x in head.split("|")]
print(tags == ["8", "9", "35"])
