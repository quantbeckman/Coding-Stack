#include <iostream>
#include <sstream>
#include <quickfix/fix44/NewOrderSingle.h>
int main() {
  FIX44::NewOrderSingle m;
  m.set(FIX::OrderQty(12.5));
  FIX::OrderQty q;
  m.get(q);
  std::cout << q.getValue() * 2;
}
