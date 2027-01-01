from itertools import groupby
names = ["ABC", "ABC", "XYZ", "ABC"]
for k, group in groupby(names):
    print(k, len(list(group)))
