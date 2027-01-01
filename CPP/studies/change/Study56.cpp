#include <iostream>
#include <numeric>
#include <vector>
int main() {
    std::vector<int> p{100, 105, 101};
    std::vector<int> d(p.size());
    std::adjacent_difference(p.begin(), p.end(),
                             d.begin());
    for (int x : d) std::cout << x << '\n';
}
