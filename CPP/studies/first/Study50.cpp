#include <iostream>
#include <stdexcept>
double avg(int amount, int q) {
    if (q <= 0) throw std::domain_error{"No fills"};
    return double(amount) / q;
}
int main() {
    try {
        std::cout << avg(400, 4) << '\n';
    } catch (const std::domain_error& e) {
        std::cout << e.what() << '\n';
    }
}
