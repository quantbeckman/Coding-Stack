#include <iostream>
#include <sstream>
#include <quickfix/Message.h>
int main() {
  FIX::Message m;
  m.setField(FIX::Symbol("ABC"));
  m.setField(FIX::ClOrdID("C1"));
  std::cout << m.getField(11);
}
