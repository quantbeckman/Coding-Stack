#include <iostream>
#include <cmath>
int main() {
    double price{103}, tick{5};
    auto n = std::round(price / tick);
    std::cout << n * tick << '\n';
}
