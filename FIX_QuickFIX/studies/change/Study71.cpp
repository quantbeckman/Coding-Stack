#include <iostream>
#include <sstream>
#include <quickfix/SessionID.h>
int main() {
  FIX::SessionID id("FIX.4.4", "DESK", "SIM");
  std::cout << ~id;
}
