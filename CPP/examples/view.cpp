#include <iostream>
#include <memory>
#include <span>
#include <utility>
#include <vector>
int main() {
    auto series = std::make_unique<std::vector<int>>();
    series->push_back(100);
    series->push_back(103);
    auto book = std::move(series);
    std::span<const int> window{*book};
    const int* first = &window[0];
    std::cout << window[1] - *first << '\n';
}
