#include <iostream>
#include <optional>
#include <stdexcept>
std::optional<double> average(long long cost, int q) {
    if (q < 0) throw std::invalid_argument{"Negative size"};
    if (q == 0) return std::nullopt;
    return static_cast<double>(cost) / q;
}
int main() {
    for (int q : {4, 0, -1}) {
        try {
            auto m = average(100LL * q, q);
            if (m) std::cout << *m << '\n';
            else std::cout << "No price\n";
        } catch (const std::invalid_argument& e) {
            std::cout << e.what() << '\n';
        }
    }
}
