from dataclasses import dataclass

@dataclass
class Account:
    cash: int
    shares: int = 0

    def fill(self, qty: int, cents: int) -> None:
        self.cash -= qty * cents
        self.shares += qty

    def value(self, mark: int) -> int:
        return self.cash + self.shares * mark

desk = Account(65_000)
desk.fill(12, 5_000)
desk.fill(-5, 5_125)
print(desk, desk.value(5_100))
