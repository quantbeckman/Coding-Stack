#include <iostream>
#include <memory>
using namespace std;
int main() {
    auto desk = make_shared<const int>(98);
    auto log = desk;
    desk = make_shared<const int>(101);
    cout << *desk << ' ' << *log << '\n';
    cout << log.use_count() << '\n';
}
