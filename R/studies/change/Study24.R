d <- data.frame(id = c("A", "B"),
                px = c(99, 101))
x <- d[, "px", drop = FALSE]
print(class(x))
print(dim(x))
print(length(x))
