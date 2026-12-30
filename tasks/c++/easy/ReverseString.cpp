#include <iostream>
#include <string>

std::string reverseString(const std::string &str) {
    std::string reversed;
    for (std::size_t i = str.length(); i > 0; --i) {
        reversed.push_back(str[i - 1]);
    }
    return reversed;
}

int main() {
    std::string input;
    std::cout << "Enter a string: ";
    std::getline(std::cin, input);

    std::cout << "Reversed string: " << reverseString(input) << '\n';
    return 0;
}

