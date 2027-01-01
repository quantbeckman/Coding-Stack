#include <iostream>
struct Venue {
    virtual int fee() const { return 3; }
    virtual ~Venue() = default;
};
struct Discount : Venue {
    int fee() const override { return 1; }
};
int main() {
    Discount venue;
    const Venue& selected = venue;
    std::cout << selected.fee() << '\n';
}
