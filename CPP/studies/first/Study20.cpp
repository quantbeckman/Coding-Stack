#include <iostream>
#include <string>
int main() {
    std::string key{"XYZ.LN"};
    if (auto i = key.find('.'); i != std::string::npos) {
        std::cout << key.substr(i + 1) << '\n';
    } else {
        std::cout << "No venue\n";
    }
}
