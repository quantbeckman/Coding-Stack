#include <iostream>
#include <concepts>
template<std::integral T>
double dollars(T cents) { return cents / 100.0; }
template<std::floating_point T>
double dollars(T value) { return value; }
int main() {
    std::cout << dollars(350.0) << '\n';
}
