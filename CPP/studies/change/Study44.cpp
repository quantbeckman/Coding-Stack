#include <iostream>
struct Session {
    int count{0};
    void receive() { ++count; }
};
int main() {
    Session a, b;
    a.receive();
    b.receive();
    std::cout << a.count << ' ' << b.count << '\n';
}
