w <- data.frame(id = c("A", "B", "C"),
                weight = c(0.5, 0.3, 0.2))
r <- data.frame(id = c("B", "A"), ret = c(-0.02, 0.01))
stopifnot(!anyDuplicated(w$id), !anyDuplicated(r$id))
stopifnot(!anyNA(w$id), !anyNA(r$id))
d <- merge(w, r, by = "id", all.x = TRUE)
d <- d[match(w$id, d$id), ]
d$contribution <- d$weight * d$ret
print(d)
print(sum(d$weight[is.na(d$ret)]))
print(sum(d$contribution))
