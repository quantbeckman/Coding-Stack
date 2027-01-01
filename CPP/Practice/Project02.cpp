#include <iostream>
#include <set>
#include <array>
using Pair = std::array<int,2>;
int main() {
    for (Pair x : {Pair{3,4}, Pair{4,3},
                   Pair{3,3}}) {
        std::set<int> q(x.begin(),x.end());
        if (q.size() == 1)
            std::cout << *q.begin() << '\n';
        else
            std::cout << "Review\n";
    }
}
