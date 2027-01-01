#include <iostream>
#include <algorithm>
#include <vector>
int main() {
    std::vector<int> p{99, 99, 101, 99};
    std::ranges::sort(p);
    auto end = std::unique(p.begin(), p.end());
    p.erase(end, p.end());
    for (int x : p) std::cout << x << '\n';
}
