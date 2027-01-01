from itertools import permutations
from Project01 import reports
from Project02 import replay

expected = [(20, True, -3), (40, False, 0),
            (60, True, 1)]
count = 0
for rows in permutations(reports):
    if list(replay(rows)) != expected:
        raise ValueError(rows)
    count += 1
print(count)
