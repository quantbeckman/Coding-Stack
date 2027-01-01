from Project01 import reports, known
from Project02 import replay

missing = reports[1:]
early = [(1, 19, 48)] + reports[2:]
for rows in [missing, early]:
    print(known(rows, 1, 20),
          next(replay(rows)))

print(known(missing, 1, 23))
