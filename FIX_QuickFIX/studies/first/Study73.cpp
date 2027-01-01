#include <iostream>
#include <sstream>
#include <quickfix/MessageStore.h>
int main() {
  FIX::MemoryStore s;
  s.incrNextSenderMsgSeqNum();
  std::cout << s.getNextSenderMsgSeqNum();
}
