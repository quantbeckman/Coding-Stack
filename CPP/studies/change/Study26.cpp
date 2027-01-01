#include <iostream>
int main() {
    int bid{8}, ask{12};
    int* chosen = &ask;
    *chosen += 2;
    std::cout << bid << ' ' << ask << '\n';
}
