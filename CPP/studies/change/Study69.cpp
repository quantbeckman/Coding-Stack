#include <iostream>
#include <cmath>
#include <limits>
int main() {
    double p = 0.0;
    if (std::isfinite(p))
        std::cout << p << '\n';
    else
        std::cout << "No observation\n";
}
