def make_fee(rate):
    def charge(q):
        return rate * q
    return charge

fee = make_fee(2)
print(fee(25), fee(60))
