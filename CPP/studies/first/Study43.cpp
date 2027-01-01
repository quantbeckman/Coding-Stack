#include <iostream>
class Account {
    int cap;
public:
    explicit Account(int n) : cap{n} {}
    bool allows(int q) const { return q <= cap; }
};
int main() {
    const Account a{20};
    std::cout << std::boolalpha << a.allows(18) << '\n';
}
