#include <iostream>
#include <type_traits>
template<class T>
void describe(T x) {
    if constexpr (std::is_signed_v<T>)
        std::cout << "signed ";
    else
        std::cout << "unsigned ";
    std::cout << x << '\n';
}
int main() {
    describe(12u);
}
