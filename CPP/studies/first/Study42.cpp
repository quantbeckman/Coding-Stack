#include <iostream>
enum class State { Working, Filled, Canceled };
int main() {
    auto s = State::Working;
    bool cancel = s == State::Working;
    std::cout << std::boolalpha << cancel << '\n';
}
