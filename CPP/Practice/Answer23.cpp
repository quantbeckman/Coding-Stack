#include <iostream>
#include <set>
#include <array>
using namespace std;
struct Fill { int id, qty; };
int main() {
    array<Fill,4> rows{{
        {16,2},{17,3},{17,4},{18,5}
    }};
    set<int> seen;
    int raw = 0, kept = 0;
    for (auto [id,n] : rows) {
        raw += n;
        if (seen.insert(id).second)
            kept += n;
    }
    cout << raw << ' ' << kept << '\n';
}
