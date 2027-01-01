#include <iostream>
#include <future>
int charge(int q) { return q * 2; }
int main() {
    auto job = std::async(
        std::launch::async, charge, 11);
    int fixed{5};
    std::cout << fixed + job.get() << '\n';
    std::cout << job.valid() << '\n';
}
