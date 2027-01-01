#include <iostream>
#include <vector>
using namespace std;
int main() {
    vector<int> left{12,7};
    auto index = left.size() - 1;
    int saved = left[index];
    left.push_back(3);
    left.insert(left.begin()+1,10);
    cout << saved << ' ' << left.at(index)
         << ' ' << left.back() << '\n';
}
