#include <iostream>
#include <mutex>
#include <thread>
int main() {
    std::mutex guard;
    int cost{}, volume{};
    auto add = [&](int p, int q) {
        std::scoped_lock hold{guard};
        cost += p * q;
        volume += q;
    };
    std::jthread a(add, 100, 2), b(add, 106, 1);
    a.join();
    b.join();
    std::cout << double(cost) / volume << '\n';
}
