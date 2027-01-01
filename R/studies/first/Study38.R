unit_cost <- function(cash, qty) {
  if (qty == 0) return(NA_real_)
  cash / qty
}
print(unit_cost(0, 0))
print(unit_cost(210, 2))
