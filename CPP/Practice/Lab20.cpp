#include <iostream>
#include <future>
#include <utility>
using namespace std;
pair<long long,int> block(int q, int p) {
    return {1LL * q * p,q};
}
int main() {
    auto first = async(launch::async,
                       block,2,99);
    auto second = async(launch::async,
                        block,8,104);
    auto [a,x] = first.get();
    auto [b,y] = second.get();
    cout << a+b << ' ' << x+y << '\n';
    cout << double(a+b)/(x+y) << '\n';
}
