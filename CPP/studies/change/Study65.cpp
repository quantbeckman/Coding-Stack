#include <iostream>
template<class... T>
auto bill(T... amounts) {
    return (0 + ... + amounts);
}
int main() {
    std::cout << bill(12, 3, 2, -4) << '\n';
}
