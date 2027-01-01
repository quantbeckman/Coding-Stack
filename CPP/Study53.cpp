#include <iostream>
#include <algorithm>
#include <vector>
int main() {
    std::vector<int> p{99, 100, 100, 102};
    auto it = std::ranges::lower_bound(p, 100);
    if (it != p.end()) {
        std::cout << it - p.begin() << '\n';
        std::cout << *it << '\n';
    }
}
