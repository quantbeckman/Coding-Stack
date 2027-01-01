#include <iostream>
#include <cstdint>
using namespace std;
struct WireOrder {
    char venue;
    uint64_t seq;
    char side;
};
struct Grouped {
    uint64_t seq;
    char venue;
    char side;
};
int main() {
    cout << sizeof(WireOrder[100]) << ' '
         << sizeof(Grouped[100]) << '\n';
}
