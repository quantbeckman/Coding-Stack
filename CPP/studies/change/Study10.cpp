#include <iostream>
#include <string>
int main() {
    std::string symbol{"XYZ"};
    std::string venue{"XNAS"};
    auto key = symbol + "." + venue;
    std::cout << key << ' ' << key.size() << '\n';
}
