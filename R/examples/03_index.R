p <- c(100, 105, 105, 99.75)
n <- length(p)
print(p[1])
print(p[2:4])
later <- p[-1]
earlier <- p[-n]
r <- later / earlier - 1
print(round(100 * r, 2))
print(round(100 * (prod(1 + r) - 1), 2))
print(round(100 * diff(log(p)), 3))
