class Book:
    def __init__(self):
        self.q = {"A": 0, "B": 4}
    def __contains__(self, key):
        return key in self.q

b = Book()
print("A" in b, "B" in b, "C" in b)
