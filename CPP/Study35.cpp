#include <iostream>
#include <map>
#include <string>
int main() {
    std::map<std::string, int> book{{"ABC", 5}};
    std::cout << book["XYZ"] << '\n';
    std::cout << book.size() << '\n';
}
