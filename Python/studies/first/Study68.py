row = {"kind": "fill", "q": 5, "id": 7}
match row:
    case {"kind": "fill", "q": q} if q > 0:
        print("post", q)
    case {"kind": "fill"}:
        print("review")
    case _:
        print("unknown")
