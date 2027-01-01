from functools import lru_cache

@lru_cache(maxsize=1)
def fee(q):
    print("compute", q)
    return 3 * q

print(sum(fee(q) for q in [2, 4, 2]))
print(fee.cache_info().hits)
