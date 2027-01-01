def unit(total: int, q: int) -> float | None:
    if q == 0:
        return None
    return total / q

v = unit(30, 0)
print(v, type(v).__name__)
