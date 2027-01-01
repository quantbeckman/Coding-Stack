from functools import wraps

def checked(fn):
    @wraps(fn)
    def call(q):
        if not isinstance(q, int) or q < 1:
            raise ValueError(q)
        return fn(q)
    return call

@checked
def fee(q):
    return q + 2

print(fee.__name__)
for size in [4, 0, True]:
    try:
        print(fee(size))
    except ValueError:
        print("rejected")
