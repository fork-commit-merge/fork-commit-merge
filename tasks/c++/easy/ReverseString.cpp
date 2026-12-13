#include <iostream>
#include <string>

std::string reverseString(const std::string &str) {
  // TODO: Implement the reverseString function
  return std::string(str.rbegin(), str.rend());
}

int main() {
  // TODO: Implement the main method
  const std::string str{"hello world"};
  std::string ret = reverseString(str);
  std::cout << ret << std::endl;
}
