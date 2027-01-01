#include <iostream>
#include <memory>
#include <utility>
int main() {
    auto live = std::make_unique<int>(102);
    auto saved = std::make_unique<int>(*live);
    *saved = 105;
    std::cout << (live ? *live : -1) << '\n';
    std::cout << *saved << '\n';
}
