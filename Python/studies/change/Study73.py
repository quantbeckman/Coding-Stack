def quote(p):
    try:
        if p <= 0:
            return "reject"
        return "accept"
    finally:
        print("close journal")

print(quote(12))
