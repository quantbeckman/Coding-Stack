#include <iostream>
#include <optional>
int main() {
    std::optional<int> last{0};
    int reference{103};
    std::cout << last.value_or(reference) << '\n';
    std::cout << last.has_value() << '\n';
}
