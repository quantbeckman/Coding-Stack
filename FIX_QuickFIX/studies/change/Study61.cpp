#include <iostream>
#include <sstream>
#include <quickfix/fix44/NewOrderSingle.h>
#include <quickfix/fix44/ExecutionReport.h>
int main() {
  FIX44::ExecutionReport m;
  std::cout << m.getHeader().getField(35);
}
