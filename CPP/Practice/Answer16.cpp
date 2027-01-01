#include <iostream>
#include <map>
using namespace std;
int main() {
    map<int,int> open{{7,0},{9,2}};
    (void)open[11];
    for (int id : {7,9,11}) {
        auto pos = open.find(id);
        if (pos == open.end())
            cout << "unknown\n";
        else
            cout << pos->second << '\n';
    }
    cout << open.size() << '\n';
}
