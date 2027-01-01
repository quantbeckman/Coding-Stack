#include <iostream>
#include <deque>
#include <algorithm>
using namespace std;
struct Order { int id, qty; };
int main() {
    deque<Order> q{{7,3},{9,2}};
    int need = 4;
    while (need && !q.empty()) {
        auto& top = q.front();
        int n = min(need,top.qty);
        cout << top.id << ' ' << n << '\n';
        need -= n;
        top.qty -= n;
        if (!top.qty) q.pop_front();
    }
    if (!q.empty())
        cout << "left " << q.front().qty << '\n';
}
