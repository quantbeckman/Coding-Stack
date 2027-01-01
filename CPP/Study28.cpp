#include <iostream>
#include <span>
#include <array>
int move_by(std::span<const int> x) {
    return x.back() - x.front();
}
int main() {
    std::array<int, 4> p{100, 105, 99, 102};
    std::span<const int> view{p};
    std::cout << move_by(view.first(3)) << '\n';
}
