#include <iostream>
#include <sstream>
#include <string>
int main() {
    std::istringstream row{"ABC,17,101"};
    std::string symbol;
    std::getline(row, symbol, ',');
    std::cout << symbol << '\n';
    std::cout << symbol.size() << '\n';
}
