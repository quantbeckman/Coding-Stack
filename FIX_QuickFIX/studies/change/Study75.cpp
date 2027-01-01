#include <iostream>
#include <sstream>
#include <quickfix/MessageStore.h>
int main() {
  FIX::MemoryStore s;
  s.set(9, "test frame");
  s.setNextSenderMsgSeqNum(10);
  std::vector<std::string> rows;
  s.reset();
  s.get(9, 9, rows);
  std::cout << rows.size() << " ";
  std::cout << s.getNextSenderMsgSeqNum();
}
