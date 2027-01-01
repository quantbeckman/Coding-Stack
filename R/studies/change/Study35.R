p <- c(100, 0, 101, 102)
used <- 0
for (x in p) {
  if (x <= 0) break
  used <- used + 1
}
print(used)
