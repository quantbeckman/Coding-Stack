def make_fee(rate):
    def charge(q):
        return rate * q
    return charge

fee = make_fee(3)
print(fee(25), fee(60))
