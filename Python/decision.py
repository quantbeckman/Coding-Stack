ask = 51.25
limit = 51.25
active = True
if not active:
    result = "paused"
elif ask is None:
    result = "missing"
elif 0 < ask <= limit:
    result = "eligible"
else:
    result = "outside"
print(result)
