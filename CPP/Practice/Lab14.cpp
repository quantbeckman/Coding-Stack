#include <iostream>
#include <map>
#include <algorithm>
using namespace std;
int main() {
    map<int,int> offers{{101,5},{102,8}};
    int left = 10;
    int limit = 102;
    long long paid = 0;
    for (auto [p,n] : offers) {
        if (p > limit || left == 0) break;
        int take = min(n,left);
        left -= take;
        paid += 1LL * p * take;
    }
    cout << paid << ' ' << left << '\n';
}
