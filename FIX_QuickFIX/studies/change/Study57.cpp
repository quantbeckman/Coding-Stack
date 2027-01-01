#include <iostream>
#include <sstream>
#include <quickfix/Message.h>
int main() {
  FIX::Message m;
  m.getHeader().setField(35, "D");
  m.setField(55, "ABCD");
  std::cout << m.bodyLength();
}
