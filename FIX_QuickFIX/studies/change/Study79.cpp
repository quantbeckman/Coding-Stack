#include <iostream>
#include <sstream>
#include <quickfix/DataDictionary.h>
int main() {
  FIX::DataDictionary d;
  d.addField(44);
  d.addMsgField("D", 44);
  std::cout << d.isMsgField("0", 44);
}
