def events(batches):
    for batch in batches:
        yield from batch

data = [[2, 4], [], [3]]
print(list(events(data)))
