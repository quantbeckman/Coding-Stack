#include <iostream>
#include <sstream>
#include <quickfix/Message.h>
int main() {
  FIX::Message m;
  m.getHeader().setField(8, "FIX.4.4");
  m.getHeader().setField(35, "D");
  m.setField(11, "C1");
  FIX::Message copy(m.toString());
  m.setField(11, "C2");
  std::cout << copy.getField(11);
}
