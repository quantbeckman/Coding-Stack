#include <iostream>
#include <cmath>
int main() {
    double price{103}, tick{5};
    auto n = std::floor(price / tick);
    std::cout << n * tick << '\n';
}
