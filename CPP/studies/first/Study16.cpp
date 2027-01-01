#include <iostream>
int main() {
    char type{'T'};
    switch (type) {
    case 'T': std::cout << "Trade\n"; break;
    case 'Q': std::cout << "Quote\n"; break;
    default: std::cout << "Unknown\n";
    }
}
