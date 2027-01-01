#include <iostream>
int main() {
    int paid{48}, filled{4};
    bool low = filled > 0 && paid / filled < 15;
    std::cout << std::boolalpha << low << '\n';
}
