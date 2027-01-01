#include <iostream>
class Order {
    int left;
public:
    explicit Order(int n) : left{n > 0 ? n : 0} {}
    bool fill(int q) {
        if (q <= 0 || q > left) return false;
        left -= q;
        return true;
    }
    int remaining() const { return left; }
};
int main() {
    Order order{10};
    order.fill(4);
    bool ok = order.fill(8);
    std::cout << ok << ' ' << order.remaining();
}
