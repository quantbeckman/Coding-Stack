#include <iostream>
#include <memory>
using namespace std;
int main() {
    auto queue = make_unique<int>(75);
    unique_ptr<int> gateway;
    if (!gateway)
        gateway = move(queue);
    cout << bool(queue) << ' '
         << *gateway << '\n';
}
