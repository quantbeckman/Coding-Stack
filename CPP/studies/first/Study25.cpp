#include <iostream>
int total(int day) {
    if (day <= 0) return 0;
    return day + total(day - 1);
}
int main() {
    std::cout << total(3) << '\n';
}
