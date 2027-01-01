from concurrent.futures import ThreadPoolExecutor

def value(pair):
    q, p = pair
    return q * p

rows = [(2, 50), (4, 30), (1, 90)]
with ThreadPoolExecutor(max_workers=2) as pool:
    out = list(pool.map(value, reversed(rows)))
print(out, sum(out))
