#include <iostream>
#include <memory>
using namespace std;
void show(weak_ptr<const int> view) {
    auto page = view.lock();
    if (page)
        cout << *page << '\n';
    else
        cout << "absent\n";
}
int main() {
    auto desk = make_shared<const int>(98);
    weak_ptr<const int> view = desk;
    show(view);
    auto log = desk;
    desk.reset();
    show(view);
}
