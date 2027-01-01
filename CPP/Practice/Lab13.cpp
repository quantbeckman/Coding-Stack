#include <iostream>
#include <map>
using namespace std;
int main() {
    map<int,int> asks;
    auto update = [&](int px, int n) {
        if (n == 0) asks.erase(px);
        else asks[px] = n;
        if (asks.empty()) {
            cout << "empty\n";
            return;
        }
        auto [p,q] = *asks.begin();
        cout << p << ' ' << q << '\n';
    };
    update(102,8);
    update(101,5);
    update(101,0);
}
