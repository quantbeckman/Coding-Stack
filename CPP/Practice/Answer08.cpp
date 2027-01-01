#include <iostream>
#include <memory_resource>
#include <vector>
#include <cstddef>
#include <new>
using namespace std;
int main() {
    alignas(int) byte block[256];
    pmr::monotonic_buffer_resource pool(
        block, sizeof block,
        pmr::null_memory_resource());
    pmr::vector<int> prices(&pool);
    try {
        prices.reserve(512);
        prices.push_back(102);
        cout << prices.front() << '\n';
    } catch (const bad_alloc&) {
        cout << "full\n";
    }
}
