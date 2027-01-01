from dataclasses import dataclass, field

@dataclass(order=True)
class Ask:
    price: int
    seq: int = field(compare=False)

x = Ask(50, 7)
y = Ask(50, 4)
print(min(x, y), x == y)
