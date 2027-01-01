from contextlib import contextmanager

@contextmanager
def session():
    print("open")
    try:
        yield "ABC"
    finally:
        print("close")

with session() as name:
    print(name)
