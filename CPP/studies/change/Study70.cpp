#include <iostream>
#include <cmath>
int main() {
    double recorded{101.125}, expected{101};
    double tolerance{0.0625};
    bool close = std::abs(recorded - expected)
                 <= tolerance;
    std::cout << std::boolalpha << close << '\n';
}
