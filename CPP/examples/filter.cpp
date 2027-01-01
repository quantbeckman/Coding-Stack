#include <algorithm>
#include <concepts>
#include <iostream>
#include <vector>
template<std::integral T>
auto count(const std::vector<T>& series, T minimum) {
    auto passes = [minimum](T q) { return q >= minimum; };
    return std::ranges::count_if(series, passes);
}
int main() {
    std::vector<int> q{10, 4, 12, 8};
    std::cout << count(q, 10) << '\n';
    std::ranges::sort(q);
    std::cout << q.front() << ' ' << q.back();
}
