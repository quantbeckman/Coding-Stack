#include <iostream>
#include <concepts>
using namespace std;
struct Lot { int qty; };
struct Slice { double qty; };
template<class T>
concept Whole = requires(T x) {
    requires integral<decltype(x.qty)>;
};
int shares(Whole auto fill) {
    return fill.qty;
}
int main() {
    cout << boolalpha << Whole<Lot> << ' '
         << Whole<Slice> << '\n';
    cout << shares(Lot{7}) << '\n';
}
