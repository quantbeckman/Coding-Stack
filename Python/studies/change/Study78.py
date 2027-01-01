from contextlib import contextmanager

@contextmanager
def session():
    print("open")
    try:
        yield ("ABC", 2)
    finally:
        print("close")

with session() as name:
    print(name)
