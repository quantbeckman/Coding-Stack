d <- data.frame(id = c("A", "B"),
                px = c(99, 101))
x <- d[, "px"]
print(class(x))
print(dim(x))
print(length(x))
