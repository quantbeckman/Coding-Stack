#include <iostream>
#include <algorithm>
#include <vector>
int main() {
    std::vector<int> pnl{-1, 0, 4, -3, 2};
    auto cut = std::stable_partition(
        pnl.begin(), pnl.end(),
        [](int x) { return x >= 0; });
    std::cout << cut - pnl.begin() << '\n';
    for (auto i = pnl.begin(); i != cut; ++i)
        std::cout << *i << '\n';
}
