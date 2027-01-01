#include <iostream>
#include <sstream>
#include <quickfix/SessionSettings.h>
int main() {
  std::istringstream src(
    "[DEFAULT]\nConnectionType=initiator\n"
    "HeartBtInt=30\n"
    "[SESSION]\nBeginString=FIX.4.4\n"
    "SenderCompID=D\nTargetCompID=S\n"
    "HeartBtInt=15\n");
  FIX::SessionSettings cfg(src);
  FIX::SessionID id("FIX.4.4", "D", "S");
  std::cout << cfg.get(id).getInt("HeartBtInt");
}
