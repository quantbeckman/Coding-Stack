quote <- list(bid = 99, ask = 101)
side <- "ask"
chosen <- quote[[side]]
print(chosen)
print(is.null(chosen))
