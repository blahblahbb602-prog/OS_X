// C++ (compiled): g++ main.cpp -o cpp_program && ./cpp_program
#include <iostream>
int main() {
    int total = 0;
    std::cout << "Hello from C++\n";
    for (int i = 1; i <= 5; i++) {
        total += i;
        std::cout << i << " " << total << "\n";
    }
    std::cout << "C++ OK\n";
    return 0;
}
