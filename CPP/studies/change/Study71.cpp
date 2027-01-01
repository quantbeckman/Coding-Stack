#include <iostream>
#include <chrono>
using namespace std::chrono;
int main() {
    milliseconds delay{1650};
    auto interval = duration_cast<microseconds>(delay);
    std::cout << interval.count() << '\n';
}
