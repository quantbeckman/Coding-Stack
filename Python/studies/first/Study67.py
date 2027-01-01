class Base:
    def fee(self, q):
        return q * 2

class Desk(Base):
    def fee(self, q):
        return max(25, super().fee(q))

print(Desk().fee(8), Desk().fee(20))
