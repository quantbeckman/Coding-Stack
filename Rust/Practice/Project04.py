from Project02 import extra

def checked(q, p, ref):
    for x, bits in [(q, 16), (p, 32), (ref, 32)]:
        if type(x) != int or not 0 <= x < 2**bits:
            raise ValueError(x)
    return extra(q, p, ref)

for q in [65535, 65536]:
    try:
        print(checked(q, 104, 101))
    except ValueError as err: print("reject", err)
