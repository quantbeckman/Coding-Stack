#include <iostream>
#include <sstream>
#include <quickfix/Dictionary.h>
int main() {
  FIX::Dictionary opts;
  opts.setBool("ResetOnDisconnect", false);
  std::cout << opts.getBool("ResetOnDisconnect");
}
