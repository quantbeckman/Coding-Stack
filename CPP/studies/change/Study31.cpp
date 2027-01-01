#include <iostream>
#include <vector>
int main() {
    std::vector<int> prices{99, 101};
    prices.resize(5);
    std::cout << prices.size() << '\n';
    std::cout << prices.back() << '\n';
}
