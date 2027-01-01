from ledger import reconcile
a = ("E1", 40, 2500, 40, 60)
b = ("E2", 60, 2505, 100, 0)

print(reconcile([]))
print(reconcile([a]))
print(reconcile([a, b, a]))
for case in [[b], [a, ("E1", 40, 2501, 40, 60)],
             [a, ("E2", 60, 2505, 100, 1)]]:
    try:
        reconcile(case)
    except ValueError as error:
        print(error)
    else:
        raise AssertionError("bad input accepted")
