symbols <- c("AB", "ABC", "XAB", "BA")
pattern <- "^AB"
ok <- grepl(pattern, symbols)
print(ok)
print(symbols[ok])
