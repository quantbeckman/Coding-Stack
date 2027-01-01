def profit(qty, entry, sale, *, fees=0):
    if fees < 0:
        raise ValueError("negative fees")
    return qty * (sale - entry) - fees

if __name__ == "__main__":
    print(profit(12, 5000, 5125, fees=70))
