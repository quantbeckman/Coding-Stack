#include <iostream>
int main() {
    int last{6};
    for (int day = 2; day <= last; day += 2) {
        std::cout << day << '\n';
    }
}
