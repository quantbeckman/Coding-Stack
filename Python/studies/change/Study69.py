class Book:
    def __init__(self):
        self.q = {"A": 0, "B": 4}
    def __contains__(self, key):
        return self.q.get(key, 0) != 0

b = Book()
print("A" in b, "B" in b, "C" in b)
