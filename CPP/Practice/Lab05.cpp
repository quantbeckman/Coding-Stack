#include <iostream>
#include <string>
#include <utility>
using namespace std;
void store(const string& s) {
    cout << "copy " << s << '\n';
}
void store(string&& s) {
    cout << "take " << s << '\n';
}
template<class T>
void send(T&& ticket) {
    store(forward<T>(ticket));
}
int main() {
    string draft = "D1";
    send(draft);
    send(string{"D2"});
}
