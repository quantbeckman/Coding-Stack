#include <iostream>
#include <queue>
#include <vector>
#include <functional>
int main() {
    std::priority_queue<int, std::vector<int>,
                        std::greater<int>> levels;
    for (int p : {102, 99, 100}) levels.push(p);
    std::cout << levels.top() << '\n';
    levels.pop();
    std::cout << levels.top() << '\n';
}
