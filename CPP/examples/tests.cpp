#include "mean.hpp"
#include <iostream>
#include <stdexcept>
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
