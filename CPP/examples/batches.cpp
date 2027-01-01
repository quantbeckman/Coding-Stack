#include <algorithm>
#include <iostream>
int main() {
    int left{41};
    for (int i = 1; left > 0; ++i) {
        int sent = std::min(left, 10);
        std::cout << i << ' ' << sent << '\n';
        left -= sent;
    }
}
