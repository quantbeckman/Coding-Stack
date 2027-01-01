#include <iostream>
#include <thread>
int main() {
    int amount{};
    int size{5};
    std::thread worker([&amount, size] {
        amount = size * 100;
    });
    size = 7;
    worker.join();
    std::cout << amount << ' ' << size << '\n';
}
