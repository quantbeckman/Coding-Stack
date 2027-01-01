#include <iostream>
#include <map>
#include <utility>
int main() {
    std::map<int,int> book;
    using Fill = std::pair<int,int>;
    for (auto [id,q] : {Fill{17,3},Fill{17,4}}) {
        auto [p,ok] = book.emplace(id,q);
        if (!ok && p->second != q)
            std::cout << "Check " << id << '\n';
    }
}
