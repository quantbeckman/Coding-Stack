def positive(fn):
    def checked(q):
        return fn(q) if q > 0 else None
    return checked

def amount(q):
    return 50 * q

print(amount(-3), amount(2))
