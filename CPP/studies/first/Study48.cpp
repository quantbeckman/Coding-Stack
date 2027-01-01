#include <iostream>
#include <memory>
int main() {
    auto quote = std::make_shared<int>(103);
    std::weak_ptr<int> watch = quote;
    quote.reset();
    auto view = watch.lock();
    if (view) std::cout << *view << '\n';
    else std::cout << "Expired\n";
}
