#include <array>
#include <iostream>
struct Fill { int qty, cents; };
int main() {
    std::array f{Fill{2,100},Fill{3,100},
                 Fill{5,104}};
    long long cash = 0, qty = 0;
    for (auto row : f) {
        qty += row.qty;
        cash += 1LL * row.qty * row.cents;
    }
    std::cout << qty << ' ' << cash << '\n';
}
