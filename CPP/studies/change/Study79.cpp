#include <iostream>
#include <atomic>
#include <thread>
int main() {
    std::atomic<int> count{0};
    auto add = [&count](int n) {
        count.fetch_add(n);
    };
    std::jthread a(add, 4), b(add, 9);
    a.join();
    b.join();
    std::cout << count.load() << '\n';
}
