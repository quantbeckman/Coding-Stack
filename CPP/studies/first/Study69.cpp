#include <iostream>
#include <cmath>
#include <limits>
int main() {
    double p = std::numeric_limits<double>::quiet_NaN();
    if (std::isfinite(p))
        std::cout << p << '\n';
    else
        std::cout << "No observation\n";
}
