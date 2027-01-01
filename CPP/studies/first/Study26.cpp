#include <iostream>
int main() {
    int bid{8}, ask{12};
    int* chosen = &bid;
    *chosen += 2;
    std::cout << bid << ' ' << ask << '\n';
}
