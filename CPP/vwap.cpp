#include <iomanip>
#include <iostream>
#include <set>
#include <stdexcept>
#include <vector>
struct Fill { int id, p, q; };
double vwap(const std::vector<Fill>& rows) {
    if (rows.empty() || rows.size() > 1'000'000)
        throw std::invalid_argument{"Size"};
    std::set<int> seen;
    long long amount{}, volume{};
    for (const auto& [id, p, q] : rows) {
        if (id <= 0 || !seen.insert(id).second ||
            p <= 0 || p > 1'000'000 || q <= 0 || q > 1'000'000)
            throw std::invalid_argument{"Invalid row"};
        amount += 1LL * p * q;
        volume += q;
    }
    return static_cast<double>(amount) / volume;
}
int main() {
    std::vector<Fill> data{{1,100,4}, {2,103,5}, {3,103,1}};
    std::cout << std::fixed << std::setprecision(2)
              << vwap(data) << '\n';
}
