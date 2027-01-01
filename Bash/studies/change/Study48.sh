market=US
show() { echo "$market"; }
report() {
  market=EU
  show
}
report
show
