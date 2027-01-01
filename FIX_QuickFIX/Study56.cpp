#include <iostream>
#include <sstream>
#include <quickfix/Message.h>
int main() {
  FIX::Message m;
  m.getHeader().setField(35, "0");
  std::cout << m.isAdmin();
}
