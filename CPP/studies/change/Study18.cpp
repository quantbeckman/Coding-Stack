#include <iostream>
int main() {
    int pending{0}, checks{0};
    do {
        ++checks;
        if (pending > 0) --pending;
    } while (pending > 0);
    std::cout << checks << '\n';
}
