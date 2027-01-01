#include <iostream>
void apply(int& left, int q) {
    left -= q;
    std::cout << left << '\n';
}
int main() {
    int pending{10};
    apply(pending, 4);
    std::cout << pending << '\n';
}
