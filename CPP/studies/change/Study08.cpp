#include <iostream>
int main() {
    int spread{3};
    bool pass = spread <= 3;
    std::cout << std::boolalpha << pass << '\n';
}
