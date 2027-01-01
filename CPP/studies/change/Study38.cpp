#include <iostream>
#include <string_view>
int main() {
    std::string_view key{"LSE:ABC"};
    key.remove_prefix(4);
    std::cout << key << '\n';
    std::cout << key.size() << '\n';
}
