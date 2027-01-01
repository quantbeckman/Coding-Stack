#include <iostream>
#include <bitset>
int main() {
    std::bitset<3> flags{0b101};
    std::cout << flags << '\n';
    std::cout << flags.test(2) << '\n';
}
