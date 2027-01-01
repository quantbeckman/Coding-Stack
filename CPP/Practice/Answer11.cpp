#include <iostream>
#include <array>
using namespace std;
int main() {
    array<int, 6> px{98,102,99,104,103,101};
    size_t i = 0;
    int total = 0;
    for (; i + 4 <= px.size(); i += 4) {
        int lane[4];
        for (size_t j = 0; j < 4; ++j)
            lane[j] = px[i+j] - 100;
        for (int x : lane) total += x;
    }
    cout << total << ' ';
    for (; i < px.size(); ++i)
        total += px[i] - 100;
    cout << total << '\n';
}
