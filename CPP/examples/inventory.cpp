#include <iostream>
#include <map>
#include <string>
#include <vector>
enum class Side { Buy, Sell };
struct Fill {
    std::string symbol;
    Side side;
    int q;
};
int main() {
    std::vector<Fill> data{
        {"XYZ", Side::Buy, 10}, {"ABC", Side::Buy, 8},
        {"XYZ", Side::Sell, 4}};
    std::map<std::string, long long> balance;
    for (const auto& f : data)
        balance[f.symbol] += f.side == Side::Buy ? f.q : -f.q;
    for (const auto& [s, q] : balance)
        std::cout << s << ' ' << q << '\n';
}
