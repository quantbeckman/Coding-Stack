#include <iostream>
#include <vector>
int main() {
    std::vector<int> q{10, 4, 6};
    q.erase(q.begin() + 1);
    for (int n : q) std::cout << n << '\n';
}
