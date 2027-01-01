#include <iostream>
int main() {
    int total{};
    for (int size : {3, -1, 4}) {
        if (size < 0) continue;
        total += size;
    }
    std::cout << total << '\n';
}
