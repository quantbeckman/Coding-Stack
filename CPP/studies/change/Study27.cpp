#include <iostream>
int main() {
    int bid{99};
    bool available{false};
    const int* p = available ? &bid : nullptr;
    if (p) std::cout << *p << '\n';
    else std::cout << "Missing\n";
}
