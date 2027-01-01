#include <iostream>
struct Money {
    int cents;
    Money operator+(Money b) const {
        return {cents + b.cents};
    }
};
int main() {
    Money fee{5}, adjustment{-2};
    auto net = fee + adjustment;
    std::cout << net.cents << ' ' << fee.cents << '\n';
}
