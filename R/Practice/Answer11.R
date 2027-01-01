paths <- list(North = c(4, -2, 1),
              South = c(-1, 2, 5),
              West = c(0, 3, -4))
report <- function(x) {
  pool <- parallel::makeCluster(2)
  on.exit(parallel::stopCluster(pool))
  parallel::parLapply(pool, x, cumsum)
}
serial <- lapply(rev(paths), cumsum)
other <- report(rev(paths))
stopifnot(identical(serial, other))
for (id in names(other)) {
  cat(id, other[[id]], "\n")
}
