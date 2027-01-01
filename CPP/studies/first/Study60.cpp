#include <iostream>
#include <algorithm>
#include <vector>
int main() {
    std::vector<int> loss{8, 2, 11, 3, 6};
    auto rank = loss.begin() + 2;
    std::nth_element(loss.begin(), rank, loss.end());
    std::cout << *rank << '\n';
}
