default = {"fee": 5, "lot": 10}
venue = {"fee": 2}
terms = default | venue
print(terms["fee"], terms["lot"])
