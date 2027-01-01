#include <iostream>
#include <atomic>
#include <thread>
using namespace std;
int main() {
    int price = 0;
    atomic<bool> ready{false};
    thread writer([&] {
        price = 107;
        ready.store(true, memory_order_release);
        ready.notify_one();
    });
    ready.wait(false, memory_order_acquire);
    cout << price << '\n';
    writer.join();
}
