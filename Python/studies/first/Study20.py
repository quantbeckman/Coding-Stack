from decimal import Decimal as D
from decimal import ROUND_HALF_EVEN, ROUND_HALF_UP
x = D("1.025")
rule = ROUND_HALF_EVEN
print(x.quantize(D("0.01"), rounding=rule))
