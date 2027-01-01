#include <iostream>
#include <sstream>
#include <quickfix/Message.h>
int main() {
  FIX::Message m;
  m.setField(38, "0");
  m.removeField(38);
  try { std::cout << m.getField(38); }
  catch (const FIX::FieldNotFound&) {
    std::cout << "missing";
  }
}
