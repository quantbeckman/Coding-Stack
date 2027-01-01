#include <iostream>
#include <variant>
#include <string>
using Feed = std::variant<int, std::string>;
int main() {
    Feed evt{std::string{"Halt"}};
    if (auto p = std::get_if<int>(&evt))
        std::cout << *p << " cents\n";
    else
        std::cout << std::get<std::string>(evt) << '\n';
}
