#include <iostream>
#include <sstream>
#include <quickfix/fix44/NewOrderSingle.h>
int main() {
  FIX44::NewOrderSingle m;
  m.set(FIX::Side('2'));
  FIX::Side side;
  m.get(side);
  std::cout << (side.getValue() == '1');
}
