make <- function(x) {
  force(x)
  function() x
}
size <- 10
read_size <- make(size)
size <- 25
print(read_size())
