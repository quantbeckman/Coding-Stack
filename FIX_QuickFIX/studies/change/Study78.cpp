#include <iostream>
#include <sstream>
#include <quickfix/DataDictionary.h>
int main() {
  FIX::DataDictionary d;
  d.addFieldName(55, "Symbol");
  d.addFieldName(44, "Price");
  int tag = 0;
  d.getFieldTag("Price", tag);
  std::cout << tag;
}
