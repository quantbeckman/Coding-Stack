#include <iostream>
int main() {
    int inventory{-2};
    if (inventory > 0) std::cout << "Long\n";
    else if (inventory < 0) std::cout << "Short\n";
    else std::cout << "Flat\n";
}
