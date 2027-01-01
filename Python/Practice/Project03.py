from Project01 import reports
from Project02 import replay

early = reports.copy()
early[1] = (1, 19, 48)
base = list(replay(reports))
test = list(replay(early))
assert base[0] == (20, True, -3)
assert test[0] == (20, False, 0)
assert base[1:] == test[1:]
print(sum(x[2] for x in base))
print(sum(x[2] for x in test))
