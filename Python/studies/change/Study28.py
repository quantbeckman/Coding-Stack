default = {"fee": 5, "lot": 10}
venue = {"fee": 2}
terms = venue | default
print(terms["fee"], terms["lot"])
