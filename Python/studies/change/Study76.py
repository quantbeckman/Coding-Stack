import json
from decimal import Decimal

s = '{"price": 25.10}'
p = json.loads(s, parse_float=Decimal)["price"]
print(type(p).__name__, p)
