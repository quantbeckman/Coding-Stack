from dataclasses import dataclass, field

@dataclass
class Book:
    ids: list = field(default_factory=list)

a = Book()
b = Book(a.ids)
a.ids.append("E7")
print(a, b)
