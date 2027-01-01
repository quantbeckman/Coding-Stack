#include <iostream>
#include <sstream>
#include <quickfix/fix44/OrderCancelRequest.h>
int main() {
  FIX44::OrderCancelRequest m;
  m.set(FIX::ClOrdID("C3"));
  m.set(FIX::OrigClOrdID("C2"));
  FIX::OrigClOrdID id;
  m.get(id);
  std::cout << id.getValue();
}
