from collections import Counter
feed = ["E1", "E2", "E1", "E3"]
n = Counter(sorted(set(feed)))
print(n.most_common(1))
print(n["E4"])
