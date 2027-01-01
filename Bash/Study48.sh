market=US
show() { echo "$market"; }
report() {
  local market=EU
  show
}
report
show
