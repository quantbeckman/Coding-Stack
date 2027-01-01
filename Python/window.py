from collections import deque

def rolling(values, n):
    if n < 1:
        raise ValueError("positive window required")
    recent = deque()
    total = 0
    for value in values:
        recent.append(value)
        total += value
        if len(recent) > n:
            total -= recent.popleft()
        if len(recent) == n:
            yield total / n

stream = rolling((x for x in [9, 12, 15, 21]), 3)
print(next(stream), list(stream), list(stream))
