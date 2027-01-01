#include <span>
#include <iostream>
struct Fill { int q, p; };
struct Sum { long long n=0, c=0; };
Sum bill(std::span<const Fill> block) {
    Sum x;
    for (auto r : block) {
        x.n += r.q;
        x.c += 1LL * r.q * r.p;
    }
    return x;
}
int main() {
    Fill f[]{{2,100},{3,100},{5,104}};
    std::span rows{f};
    for (int k=0; k<=3; ++k) {
        auto a = bill(rows.first(k));
        auto b = bill(rows.subspan(k));
        if (a.n+b.n!=10 || a.c+b.c!=1020) return 1;
    }
    std::cout << "4 cuts passed\n";
}
