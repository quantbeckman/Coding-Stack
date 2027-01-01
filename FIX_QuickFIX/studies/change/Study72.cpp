#include <iostream>
#include <sstream>
#include <quickfix/SessionID.h>
int main() {
  using Id = FIX::SessionID;
  Id a("FIX.4.4", "D", "S", "ONE");
  Id b("FIX.4.4", "D", "S", "TWO");
  std::cout << (a == b);
}
