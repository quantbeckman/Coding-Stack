from Project02 import extra

for paid, ref in [(100001, 1), (1, 100001)]:
    q = 60000
    expected = q * (paid - ref)
    actual = extra(q, paid, ref)
    assert actual == expected
    print(actual)
