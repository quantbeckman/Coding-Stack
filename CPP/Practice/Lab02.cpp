#include <iostream>
using namespace std;
struct Hold {
    int& cash;
    explicit Hold(int& x) : cash(x) {
        cash -= 300;
    }
    Hold(const Hold&) = delete;
    ~Hold() { cash += 300; }
};
void probe(int& cash, bool open) {
    Hold hold(cash);
    cout << cash << '\n';
    if (!open) return;
    cout << "open\n";
}
int main() {
    int cash = 1000;
    probe(cash, false);
    cout << cash << '\n';
}
