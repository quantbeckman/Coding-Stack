def charge(event, ref=2502):
    match event:
        case ("fill", int(q), int(p)) if q > 0 and p > 0:
            return q * (p - ref) + 10
        case ("ack",):
            return 0
        case _:
            raise ValueError(event)

events = [("ack",), ("fill", 40, 2500), ("fill", 60, 2505)]
cost = sum(map(charge, events))
print(cost, f"{10000 * cost / (100 * 2502):.2f}")
