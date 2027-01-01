#include <iostream>
int main() {
    int fee{11};
    auto shares = 4.0;
    auto each = fee / shares;
    std::cout << each << '\n';
}
