#include <iostream>
#include <sstream>
#include <quickfix/fix44/MarketDataSnapshotFullRefresh.h>
int main() {
  using Book = FIX44::MarketDataSnapshotFullRefresh;
  Book b;
  Book::NoMDEntries row;
  row.set(FIX::MDEntryType('0'));
  b.addGroup(row);
  row.set(FIX::MDEntryType('1'));
  b.addGroup(row);
  std::cout << b.getField(268);
}
