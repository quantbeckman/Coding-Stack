def account():
    cash = 0
    def post(x):
        nonlocal cash
        cash += x
        return cash
    return post

a = account()
b = account()
print(a(10), b(-3))
