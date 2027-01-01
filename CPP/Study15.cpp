#include <iostream>
int main() {
    int bid{100}, ask{103};
    bool buy{true};
    int price = buy ? ask : bid;
    std::cout << price << '\n';
}
