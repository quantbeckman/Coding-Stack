#include <iostream>
void record(int cents) {
    std::cout << cents << " cents\n";
}
void record(double dollars) {
    std::cout << dollars << " dollars\n";
}
int main() {
    record(12.0);
}
