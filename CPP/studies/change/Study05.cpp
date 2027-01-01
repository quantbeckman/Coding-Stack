#include <iostream>
int main() {
    int paid{1001}, size{4};
    double average = static_cast<double>(paid) / size;
    std::cout << average << '\n';
}
