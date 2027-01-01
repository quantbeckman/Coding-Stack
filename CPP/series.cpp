#include <array>
#include <iostream>
#include <vector>
int main() {
    std::vector<int> sizes{10, 10, 10};
    sizes.push_back(10);
    sizes.push_back(1);
    int sum{};
    for (int q : sizes) sum += q;
    std::array<int, 2> limits{10, 20};
    std::cout << sizes.size() << ' ' << sum << ' '
              << sizes.at(4) << ' ' << limits[1];
}
