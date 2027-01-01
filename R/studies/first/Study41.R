d <- data.frame(id = c("C", "A", "B"),
                score = c(4, 4, 1))
i <- order(-d$score, d$id)
print(i)
print(d$id[i])
