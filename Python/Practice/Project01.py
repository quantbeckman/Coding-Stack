reports = [(1, 10, 51), (1, 22, 48),
           (2, 30, 49), (3, 50, 53)]

def known(rows, day, cut):
    eligible = [(n, p) for d, n, p in rows
                if d == day and n < cut]
    return max(eligible, default=(0, None))[1]

if __name__ == "__main__":
    print(known(reports, 1, 20))
    print(known(reports, 1, 23))
