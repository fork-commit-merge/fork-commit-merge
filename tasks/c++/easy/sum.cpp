// C++ - Easy 2

#include <iostream>

int main() {
    double firstNumber;
    double secondNumber;

    std::cout << "Enter two numbers: ";
    if (!(std::cin >> firstNumber >> secondNumber)) {
        std::cerr << "Please enter two valid numbers.\n";
        return 1;
    }

    std::cout << "Sum: " << firstNumber + secondNumber << '\n';
    return 0;
}
