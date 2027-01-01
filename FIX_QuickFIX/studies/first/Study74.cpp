#include <iostream>
#include <sstream>
#include <quickfix/MessageStore.h>
int main() {
  FIX::MemoryStore s;
  s.set(3, "E1");
  s.set(4, "E2");
  std::vector<std::string> rows;
  s.get(3, 4, rows);
  std::cout << rows.size();
}
