class Market:
    bid, ask = 100, 103
    @property
    def width(self):
        return self.ask - self.bid

m = Market()
old = m.width
m.ask = 105
print(old, m.width)
