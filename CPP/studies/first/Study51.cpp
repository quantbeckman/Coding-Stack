#include <iostream>
#include <algorithm>
#include <vector>
struct Fill { int p, q; };
int main() {
    std::vector<Fill> x{{102, 3}, {99, 7}, {101, 2}};
    std::ranges::sort(x, {}, &Fill::p);
    for (auto f : x) std::cout << f.p << '\n';
}
