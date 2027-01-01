#include <iostream>
#include <sstream>
#include <quickfix/fix44/NewOrderSingle.h>
int main() {
  FIX44::NewOrderSingle m;
  m.set(FIX::OrdType('2'));
  m.set(FIX::Price(25.05));
  FIX::Price px;
  std::cout << m.isSet(px);
}
