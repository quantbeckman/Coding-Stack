class Book:
    def __init__(self):
        self.q = 0
    def fill(self, x):
        self.q += x

a, b = Book(), Book()
a.fill(2)
Book.fill(a, 5)
print(a.q, b.q)
