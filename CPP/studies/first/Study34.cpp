#include <iostream>
#include <deque>
int main() {
    std::deque<int> p{100, 103, 101};
    p.push_back(106);
    p.pop_front();
    std::cout << p.front() << ' ' << p.back() << '\n';
}
