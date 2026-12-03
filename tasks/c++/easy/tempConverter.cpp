#include <iostream>
#include <iomanip>
int main() {
  double celsius,fahrenheit;
  std::cout<<"Enter temperature in celsius: ";
  std::cin>>celsius;
  fahrenheit=(celsius*9/5)+32;
  std::cout<< std::fixed << std::setprecision(2);
  std::cout<<"Temperature in fahrenheit: "<<fahrenheit<<" F"<<std::endl;
  return 0;
}
