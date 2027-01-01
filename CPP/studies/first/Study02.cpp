#include <iostream>
int main() {
    int fill{103}, reference{100}, shares{4};
    int cost = (fill - reference) * shares;
    std::cout << cost << '\n';
}
