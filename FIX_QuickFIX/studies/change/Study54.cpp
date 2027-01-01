#include <iostream>
#include <sstream>
#include <quickfix/Message.h>
int main() {
  FIX::Message m;
  m.setField(55, "LAB");
  FIX::Account a;
  if (m.getFieldIfSet(a))
    std::cout << a.getValue();
  else std::cout << "absent";
}
