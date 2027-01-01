#include <iostream>
#include <deque>
int main() {
    std::deque<int> p{100, 103, 101};
    p.push_back(106);
    p.pop_back();
    std::cout << p.front() << ' ' << p.back() << '\n';
}
