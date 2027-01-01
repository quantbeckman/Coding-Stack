#include <iostream>
#include <utility>
int main() {
    int correction{-1};
    unsigned capacity{10};
    bool less = std::cmp_less(
            static_cast<unsigned>(correction), capacity);
    std::cout << std::boolalpha << less << '\n';
}
