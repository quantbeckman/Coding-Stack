#include <iostream>
#include <charconv>
#include <string_view>
#include <system_error>
using namespace std;
void read_px(string_view s) {
    int p = 0;
    auto first = s.data();
    auto last = first + s.size();
    auto [end, ec] = from_chars(first,last,p);
    if (ec == errc{} && end == last && p >= 0)
        cout << p << '\n';
    else
        cout << "bad\n";
}
int main() {
    read_px("-5");
    read_px("103X");
    read_px("0");
}
