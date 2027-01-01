def net_return(entry: float, exit_price: float,
               *, cost: float = 0.0) -> float:
    """Return profit per dollar of entry value."""
    if entry <= 0 or cost < 0:
        raise ValueError("check entry and cost")
    return (exit_price - entry - cost) / entry

print(f"{net_return(52, 50):.2%}")
print(f"{net_return(52, 50, cost=0.08):.2%}")
