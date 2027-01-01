#include <iostream>
int main() {
    char side{'S'};
    int quantity{4}, price{100};
    bool known = side == 'B' || side == 'S';
    if (!known || quantity <= 0 || price <= 0) {
        std::cerr << "Invalid record\n";
        return 1;
    } else if (quantity > 500) {
        std::cout << "Review size\n";
        return 2;
    }
    int position = side == 'B' ? quantity : -quantity;
    std::cout << position << '\n';
}
