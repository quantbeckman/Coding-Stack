fields = "269=0|270=25|271=40|269=1|270=26"
parts = fields.split("|")
print(sum(x.startswith("269=") for x in parts))
