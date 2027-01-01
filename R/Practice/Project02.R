net <- function(gross, count, fee) {
  stopifnot(length(gross) == length(count),
            length(fee) == 1, all(count >= 0))
  sum(gross - count * fee)
}
dump("net", file = "deskbill/R/net.R")
lib <- tempfile()
dir.create(lib)
install.packages("deskbill", repos = NULL,
  type = "source", lib = lib, quiet = TRUE)
rm(net)
library(deskbill, lib.loc = lib)
value <- deskbill::net(c(5,-1,4), c(2,0,2), 2)
stopifnot(value == 0)
print(value)
