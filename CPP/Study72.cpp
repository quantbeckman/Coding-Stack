#include <iostream>
#include <chrono>
using namespace std::chrono;
int main() {
    auto date = year{2024} / February / day{29};
    std::cout << std::boolalpha << date.ok() << '\n';
}
