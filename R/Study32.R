q <- c(5, 0, NA, -4)
test <- q > 0
status <- ifelse(test, "long", "other")
print(test)
print(status)
