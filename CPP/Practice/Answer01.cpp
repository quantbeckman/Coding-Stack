#include <iostream>
#include <memory>
using namespace std;
int main() {
    auto queue = make_unique<int>(75);
    auto gateway = make_unique<int>(20);
    if (!gateway)
        gateway = move(queue);
    cout << *queue << ' '
         << *gateway << '\n';
}
