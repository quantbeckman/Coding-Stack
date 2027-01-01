#include <iostream>
struct Quote {
    int bid, ask;
    int size{1};
};
int main() {
    Quote q{.bid = 99, .ask = 102, .size = 4};
    std::cout << q.ask * q.size << '\n';
}
