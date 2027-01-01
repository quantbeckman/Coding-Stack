#include <iostream>
#include <string>
int main() {
    std::string symbol;
    int quantity{}, price{};
    if (!(std::cin >> symbol >> quantity >> price)) {
        std::cerr << "Incomplete input\n";
        return 1;
    }
    std::cout << symbol << " costs "
              << 1LL * quantity * price << " cents\n";
}
