#include <iostream>
#include <iomanip>
int main() {
    double price = 101.0 / 8;
    std::cout << std::fixed << std::setprecision(3);
    std::cout << price << '\n';
    std::cout << price * 8 << '\n';
}
