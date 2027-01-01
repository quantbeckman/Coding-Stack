#include <iostream>
#include <cstdlib>
using namespace std;
int main() {
    int shares = 2 + 8;
    int amount = 2*99 + 8*105;
    bool ok = shares == 10 && amount == 1038;
    cout << shares << ' ' << amount << '\n';
    return ok ? EXIT_SUCCESS : EXIT_FAILURE;
}
