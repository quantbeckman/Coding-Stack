#include <iostream>
struct Fee {
    virtual long long cost(int q) const = 0;
    virtual ~Fee() = default;
};
struct Flat : public Fee {
    long long cost(int) const override { return 20; }
};
struct Variable : public Fee {
    long long cost(int q) const override { return 2LL * q; }
};
void show(const Fee& fee, int q) {
    std::cout << fee.cost(q) << '\n';
}
int main() {
    Flat f;
    Variable v;
    show(f, 15);
    show(v, 15);
}
