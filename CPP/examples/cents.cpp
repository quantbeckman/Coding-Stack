#include <iostream>
int main() {
    constexpr int parts{2};
    const int total{41};
    int first = total / parts;
    int extra = total % parts;
    int second = first + extra;
    long long cost = 2'500LL * first + 2'503LL * second;
    auto average = static_cast<double>(cost) / total;
    std::cout << cost << ' ' << average << '\n';
}
