#include <iostream>
int gap(int fill, int mark) {
    return fill - mark;
}
int main() {
    int trade{104}, benchmark{101};
    std::cout << gap(benchmark, trade) << '\n';
}
