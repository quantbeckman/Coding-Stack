#include <iostream>
int main() {
    int limit{10};
    auto passes = [&limit](int q) {
        return q <= limit;
    };
    limit = 8;
    std::cout << std::boolalpha << passes(9) << '\n';
}
