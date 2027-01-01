cost <- function(first) {
  second <- 100L - first
  stopifnot(all(first > 0 & second > 0))
  first * (2500 - 2502) + second * (2505 - 2502) + 20
}
print(cost(40L))
print(round(10000 * cost(40L) / (100 * 2502), 2))
trials <- data.frame(first = 1:99)
trials$cents <- cost(trials$first)
print(subset(trials, cents == 0))
