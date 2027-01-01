#include <iostream>
#include <sstream>
#include <quickfix/fix44/MarketDataSnapshotFullRefresh.h>
int main() {
  using Book = FIX44::MarketDataSnapshotFullRefresh;
  Book b;
  Book::NoMDEntries row;
  row.set(FIX::MDEntryType('0'));
  row.set(FIX::MDEntrySize(40));
  b.addGroup(row);
  row.set(FIX::MDEntrySize(60));
  b.replaceGroup(1, row);
  b.getGroup(1, row);
  std::cout << row.getField(271);
}
