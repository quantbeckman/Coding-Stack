#include <iostream>
#include <sstream>
#include <quickfix/Message.h>
int main() {
  FIX::Message m;
  m.setField(44, "25.05");
  m.setField(99, "25.06");
  std::cout << m.getField(44);
}
