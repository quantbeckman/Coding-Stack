#include <iostream>
#include <vector>
int main() {
    std::vector<int> q(3, 100);
    int total{};
    for (int x : q) total += x;
    std::cout << q.size() << ' ' << total << '\n';
}
