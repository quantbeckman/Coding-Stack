#include <iostream>
#include <utility>
std::pair<int, int> split(int q, int lot) {
    return {q / lot, q % lot};
}
int main() {
    auto [full, left] = split(125, 20);
    std::cout << full << ' ' << left << '\n';
}
