#include <iostream>
int main() {
    int bid{100}, ask{100};
    bool reject = bid <= 0 || ask < bid;
    std::cout << std::boolalpha << reject << '\n';
}
