#include <iostream>
#include <array>
#include <cstddef>
template<std::size_t N>
double mean(const std::array<int, 4>& p) {
    static_assert(N > 0 && N <= 4);
    double total{};
    for (auto i = 4 - N; i < 4; ++i)
        total += p[i];
    return total / N;
}
int main() {
    std::array<int, 4> p{94, 98, 102, 106};
    std::cout << mean<4>(p) << '\n';
}
