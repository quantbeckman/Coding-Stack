#include <fstream>
#include <iostream>
#include <sstream>
#include <string>
int main() {
    std::ifstream file{"data.txt"};
    std::istringstream sample{"4 100\n4\n3 101\n"};
    std::istream& source = file ? file :
        static_cast<std::istream&>(sample);
    std::string line;
    while (std::getline(source, line)) {
        std::istringstream row{line};
        int q{}, p{};
        char extra{};
        if (!(row >> q >> p) || (row >> extra))
            std::cout << "Error\n";
        else
            std::cout << 1LL * q * p << '\n';
    }
    if (source.bad()) return 1;
}
