class Quote:
    def __init__(self, cents):
        self.cents = cents
    @classmethod
    def read(cls, text):
        return cls(text)

x = Quote.read("0050")
print(x.cents, type(x.cents).__name__)
