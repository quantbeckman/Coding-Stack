#include <future>
#include <iostream>
struct Total { long long cost, quantity; };
int main() {
    auto block = [](int p, int q) -> Total {
        return {1LL * p * q, q};
    };
    auto task = std::async(std::launch::async, block, 100, 4);
    Total b = block(103, 6);
    Total a = task.get();
    double sum = static_cast<double>(a.cost + b.cost);
    std::cout << sum / (a.quantity + b.quantity);
}
