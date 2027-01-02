#include <iostream>
#include <string>

std::string reverseString(const std::string &str) {
   int left = 0;
    int right = str.length()-1;
    while(left< right) {
        swap(str[left], str[right]);
        left++;
        right--;
    }

    return str;
}

int main() {
    string str;
    cout << "Enter a string: ";
    cin>> str;
    cout << reverseString(str) << endl;

    return 0;
}

