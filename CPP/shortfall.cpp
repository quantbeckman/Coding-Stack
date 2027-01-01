#include <array>
#include <iostream>

struct Trade { int qty, px; };

constexpr long long cost(std::array<Trade, 2> fills,
                         int reference = 2502) {
    long long total{};
    for (auto [qty, px] : fills)
        total += qty * (1LL * px - reference) + 10;
    return total;
}

int main() {
    constexpr std::array fills{Trade{40, 2500}, Trade{60, 2505}};
    static_assert(cost(fills) == 120);
    std::cout << cost(fills) << '\n';
}
