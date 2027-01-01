#include <iostream>
#include <set>
int main() {
    std::multiset<int> ids{7, 8, 7, 9};
    std::cout << ids.size() << '\n';
    std::cout << ids.count(7) << '\n';
}
