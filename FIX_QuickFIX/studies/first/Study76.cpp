#include <iostream>
#include <sstream>
#include <quickfix/Dictionary.h>
int main() {
  FIX::Dictionary opts;
  opts.setString("HeartBtInt", "30");
  int interval = opts.getInt("HeartBtInt");
  std::cout << 2 * interval;
}
