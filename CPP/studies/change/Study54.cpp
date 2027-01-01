#include <iostream>
#include <numeric>
#include <vector>
int main() {
    std::vector<double> fees{0.75, 0.75, 0.50};
    auto total = std::accumulate(
        fees.begin(), fees.end(), 0.0);
    std::cout << total << '\n';
}
