#include <iostream>
#include <charconv>
#include <string>
int main() {
    std::string raw{"120sh"};
    auto begin = raw.data();
    auto end = begin + raw.size();
    int q{};
    auto [ptr, ec] = std::from_chars(begin, end, q);
    if (ec == std::errc{})
        std::cout << q << ' ' << (ptr == end) << '\n';
}
