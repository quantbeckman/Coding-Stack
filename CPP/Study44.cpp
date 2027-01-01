#include <iostream>
struct Session {
    inline static int count{0};
    void receive() { ++count; }
};
int main() {
    Session a, b;
    a.receive();
    b.receive();
    std::cout << a.count << ' ' << b.count << '\n';
}
