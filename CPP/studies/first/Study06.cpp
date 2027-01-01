#include <iostream>
int main() {
    int held{12};
    int sold{5};
    held -= sold;
    std::cout << held << '\n';
}
