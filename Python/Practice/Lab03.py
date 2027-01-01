from typing import Protocol

class Broker(Protocol):
    def fee(self, qty: int) -> int: ...

class Fixed:
    def fee(self, qty: int) -> int:
        return 10

class PerShare:
    def fee(self, qty: int) -> int:
        return qty

def bill(desk: Broker) -> int:
    sizes = [6, 14, 30]
    return sum(desk.fee(q) for q in sizes)

print(bill(Fixed()), bill(PerShare()))
