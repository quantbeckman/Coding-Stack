#include <iostream>
#include <atomic>
#include <thread>
using namespace std;
atomic<int> room{14};
bool reserve(int n) {
    int old = room.load();
    while (old >= n) {
        if (room.compare_exchange_weak(
                old, old - n))
            return true;
    }
    return false;
}
int main() {
    bool a = false, b = false;
    thread x([&] { a = reserve(7); });
    thread y([&] { b = reserve(7); });
    x.join();
    y.join();
    cout << a+b << ' ' << room.load() << '\n';
}
