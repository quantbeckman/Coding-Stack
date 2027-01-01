#include <iostream>
#include <algorithm>
#include <vector>
struct Tick { int minute, id; };
int main() {
    std::vector<Tick> x{{2, 8}, {1, 4}, {2, 7}};
    std::stable_sort(x.begin(), x.end(),
        [](Tick a, Tick b) {
            return a.minute < b.minute;
        });
    for (auto t : x) std::cout << t.id << '\n';
}
