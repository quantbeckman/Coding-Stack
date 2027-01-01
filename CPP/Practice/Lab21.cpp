#include <iostream>
#include <chrono>
#include <future>
using namespace std;
using Clock = chrono::steady_clock;
int main() {
    auto start = Clock::now();
    auto job = async(launch::async, [] {
        long long cost = 0;
        for (int i = 1; i <= 100; ++i)
            cost += 2LL * i;
        return cost;
    });
    auto cash = job.get();
    auto elapsed = Clock::now() - start;
    cout << cash << ' '
         << (elapsed >= Clock::duration::zero())
         << '\n';
}
