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
    auto a = bill(std::span{f}.first(2));
    std::cout << a.n << ' ' << a.c << '\n';
}
