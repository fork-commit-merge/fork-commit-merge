#include <iomanip>
#include <iostream>

int main() {
    double celsius;

    std::cout << "Enter temperature in Celsius: ";
    if (!(std::cin >> celsius)) {
        std::cerr << "Please enter a valid temperature.\n";
        return 1;
    }

    const double fahrenheit = (celsius * 9.0 / 5.0) + 32.0;
    std::cout << std::fixed << std::setprecision(2)
              << celsius << " Celsius is " << fahrenheit << " Fahrenheit.\n";
    return 0;
}