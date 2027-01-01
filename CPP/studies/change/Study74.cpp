#include <iostream>
#include <bit>
int main() {
    unsigned bids{0b1101}, asks{0b0111};
    auto venues = bids | asks;
    std::cout << std::popcount(venues) << '\n';
}
