#include <iostream>
#include <numeric>
#include <vector>
int main() {
    std::vector<int> fills{3, -1, 4};
    std::vector<int> inventory(fills.size());
    std::inclusive_scan(fills.begin(), fills.end(),
                        inventory.begin());
    for (int x : inventory) std::cout << x << '\n';
}
