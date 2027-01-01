from itertools import islice

def batches(source, size):
    if size < 1:
        raise ValueError(size)
    stream = iter(source)
    while block := tuple(islice(stream, size)):
        yield len(block), sum(block)

fees = [2, 3, 5, 7, 11]
total = 0
stream = iter(fees)
for count, cents in batches(stream, 3):
    print(count, cents)
    total += cents
print("total", total)
print(sum(stream))
