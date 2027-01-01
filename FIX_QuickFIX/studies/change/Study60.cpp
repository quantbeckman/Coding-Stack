#include <iostream>
#include <sstream>
#include <quickfix/Message.h>
int main() {
  FIX::Message m;
  m.getHeader().setField(8, "FIX.4.4");
  m.getHeader().setField(35, "0");
  auto raw = m.toString();
  raw[raw.size() - 2] ^= 1;
  try { FIX::Message x(raw); std::cout << "ok"; }
  catch (const FIX::InvalidMessage&) {
    std::cout << "bad frame";
  }
}
