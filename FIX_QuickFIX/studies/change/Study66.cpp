#include <iostream>
#include <sstream>
#include <quickfix/fix44/ExecutionReport.h>
int main() {
  FIX44::ExecutionReport m;
  m.set(FIX::ExecType('F'));
  m.set(FIX::OrdStatus('1'));
  FIX::OrdStatus x;
  m.get(x);
  std::cout << x.getValue();
}
