#include <iostream>
#include <set>
using namespace std;
int lines(int step) {
    set<int> seen;
    for (int i = 0; i < 16; ++i) {
        int offset = 4 + i * step;
        seen.insert(offset / 64);
    }
    return static_cast<int>(seen.size());
}
int main() {
    cout << lines(4) << ' '
         << lines(32) << '\n';
}
