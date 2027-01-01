#include <iostream>
#include <sstream>
#include <quickfix/Message.h>
int main() {
  FIX::Message m;
  auto& h = m.getHeader();
  h.setField(8, "FIX.4.4");
  h.setField(35, "0");
  m.setField(112, "T1");
  m.toString();
  std::cout << m.getTrailer().getField(10);
}
