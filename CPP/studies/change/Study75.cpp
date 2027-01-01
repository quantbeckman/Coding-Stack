#include <iostream>
#include <filesystem>
namespace fs = std::filesystem;
int main() {
    fs::path folder{"quotes"};
    auto file = folder / "XYZ.csv.gz";
    std::cout << file.stem().string() << '\n';
    std::cout << file.extension().string() << '\n';
}
