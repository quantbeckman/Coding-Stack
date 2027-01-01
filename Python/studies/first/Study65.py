from dataclasses import dataclass, field

@dataclass
class Book:
    ids: list = field(default_factory=list)

a, b = Book(), Book()
a.ids.append("E7")
print(a, b)
