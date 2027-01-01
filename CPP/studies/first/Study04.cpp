#include <iostream>
int main() {
    int order{340};
    const int lot{100};
    std::cout << order / lot << " lots\n";
    std::cout << order % lot << " shares left\n";
}
