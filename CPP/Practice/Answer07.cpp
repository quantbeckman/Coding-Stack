#include <iostream>
using namespace std;
template<bool Ticket, int Rate>
constexpr int fee(int n) {
    static_assert(Rate >= 0);
    int cost = Rate * n;
    if constexpr (Ticket)
        cost += 35;
    return cost;
}
int main() {
    static_assert(fee<true, 2>(80) == 195);
    int qty = 40;
    cout << 2 * fee<false, 2>(qty) << ' '
         << 2 * fee<true, 2>(qty) << '\n';
}
