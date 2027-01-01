#include <iostream>
int fee(int q, int rate = 2) {
    return q * rate;
}
int main() {
    int shares{12};
    std::cout << fee(shares, 3) << '\n';
}
