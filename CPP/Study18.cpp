#include <iostream>
int main() {
    int pending{0}, checks{0};
    while (pending > 0) {
        ++checks;
        if (pending > 0) --pending;
    }
    std::cout << checks << '\n';
}
