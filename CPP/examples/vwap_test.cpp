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
#include <cassert>
#include <cmath>
int main() {
    const auto a = vwap({{1,100,4}, {2,103,5}, {3,103,1}});
    const auto b = vwap({{1,100,4}, {2,103,6}});
    assert(std::abs(a - 101.8) < 1e-9);
    assert(a == b);
    auto rejects = [](const std::vector<Fill>& x) {
        try { vwap(x); }
        catch (const std::invalid_argument&) { return true; }
        return false;
    };
    assert(rejects({}));
    assert(rejects({{1,100,0}}));
    assert(rejects({{1,100,4}, {1,103,6}}));
    std::cout << "OK\n";
}
