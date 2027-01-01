market <- factor(c("A", "B", "A", "C"))
day <- market[1:3]
shown <- day
print(levels(shown))
print(table(shown))
