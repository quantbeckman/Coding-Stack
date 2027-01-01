from math import isclose
gross = 0.1 + 0.2
print(gross)
print(isclose(gross, 0.3, abs_tol=1e-12, rel_tol=0))
