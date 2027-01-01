#include <iostream>
#include <ranges>
#include <vector>
int main() {
    std::vector<int> p{98, 102, 105};
    int limit{100};
    auto xs = p
        | std::views::filter([limit](int x) {
            return x > limit;
        })
        | std::views::transform([limit](int x) {
            return x - limit;
        });
    for (int x : xs) std::cout << x << '\n';
}
