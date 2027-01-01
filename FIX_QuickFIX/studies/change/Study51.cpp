#include <iostream>
#include <sstream>
#include <quickfix/Message.h>
int main() {
  FIX::Message m;
  m.getHeader().setField(49, "DESK");
  m.setField(55, "ABC");
  std::cout << m.getHeader().isSetField(49);
}
