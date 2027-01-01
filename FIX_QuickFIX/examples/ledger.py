def reconcile(events, ordered=100):
    if ordered <= 0:
        raise ValueError("order size")
    seen, units, cash = {}, 0, 0
    for event in events:
        key, qty, cents, cum, leaves = event
        if key in seen:
            if seen[key] != event:
                raise ValueError("conflict")
            continue
        if not key or qty <= 0 or cents <= 0:
            raise ValueError("fill")
        if cum != units + qty or cum > ordered:
            raise ValueError("cumulative quantity")
        if leaves != ordered - cum:
            raise ValueError("open quantity")
        seen[key] = event
        units, cash = cum, cash + qty * cents
    return units, cash, ordered - units
