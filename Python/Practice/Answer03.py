from typing import Protocol

class Broker(Protocol):
    def fee(self, qty: int) -> int: ...

class Fixed:
    def fee(self, qty: int) -> int:
        return 10

class PerShare:
    def fee(self, qty: int) -> int:
        return min(qty, 12)

def bill(desk: Broker) -> int:
    sizes = [1, 1, 48]
    return sum(desk.fee(q) for q in sizes)

print(bill(Fixed()), bill(PerShare()))
