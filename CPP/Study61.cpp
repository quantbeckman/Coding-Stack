#include <iostream>
template<class T>
T half_spread(T bid, T ask) {
    return (ask - bid) / 2;
}
int main() {
    std::cout << half_spread(100, 103) << '\n';
}
