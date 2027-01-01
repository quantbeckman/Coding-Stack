#include <iostream>
constexpr unsigned long long operator""_lots(
    unsigned long long n) {
    return 100 * n;
}
int main() {
    constexpr auto size = 3_lots;
    std::cout << size << " shares\n";
}
