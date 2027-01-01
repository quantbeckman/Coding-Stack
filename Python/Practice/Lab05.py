import decimal as d

rate = d.Decimal("0.5")
sizes = [3, 5]
before = d.getcontext().rounding

with d.localcontext() as rules:
    rules.rounding = d.ROUND_HALF_EVEN
    def charge(q):
        return (q * rate).quantize(d.Decimal(1))

    parts = [charge(n) for n in sizes]
    print(*parts)
    print(sum(parts), charge(sum(sizes)))

print(d.getcontext().rounding == before)
