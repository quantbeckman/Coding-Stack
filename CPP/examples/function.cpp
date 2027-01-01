#include <algorithm>
#include <iostream>
int take(int& left, int limit = 10) {
    if (left <= 0 || limit <= 0) return 0;
    const int sent = std::min(left, limit);
    left -= sent;
    return sent;
}
int main() {
    int balance{41};
    int first = take(balance);
    int second = take(balance, 15);
    std::cout << first << ' ' << second << ' ' << balance;
}
