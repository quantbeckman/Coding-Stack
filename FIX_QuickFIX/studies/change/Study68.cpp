#include <iostream>
#include <sstream>
#include <quickfix/fix44/MarketDataSnapshotFullRefresh.h>
int main() {
  using Book = FIX44::MarketDataSnapshotFullRefresh;
  Book b;
  Book::NoMDEntries row;
  for (char c : {'0', '1'}) {
    row.set(FIX::MDEntryType(c));
    b.addGroup(row);
  }
  b.getGroup(2, row);
  std::cout << row.getField(269);
}
