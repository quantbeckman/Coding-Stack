#include <iostream>
int main() {
    int paid{0}, filled{0};
    bool low = filled > 0 && paid / filled < 15;
    std::cout << std::boolalpha << low << '\n';
}
